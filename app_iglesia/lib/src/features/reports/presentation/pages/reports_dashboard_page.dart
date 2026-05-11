import 'package:app_iglesia/src/core/access/app_role.dart';
import 'package:app_iglesia/src/features/auth/domain/entities/app_user.dart';
import 'package:app_iglesia/src/features/organization/domain/entities/organization_configuration.dart';
import 'package:app_iglesia/src/features/reports/domain/entities/monthly_growth_report.dart';
import 'package:flutter/material.dart';

class ReportsDashboardPage extends StatelessWidget {
  const ReportsDashboardPage({
    required this.currentUser,
    required this.configuration,
    required this.reports,
    super.key,
  });

  final AppUser currentUser;
  final OrganizationConfiguration configuration;
  final List<MonthlyGrowthReport> reports;

  @override
  Widget build(BuildContext context) {
    final canSeeGlobal = currentUser.accessProfile.roles.any(
      (role) => configuration.isRoleActive(role) && role.canViewGlobalReports,
    );
    final canSeeDepartment = currentUser.accessProfile.roles.any(
      (role) =>
          configuration.isRoleActive(role) && role.canViewDepartmentReports,
    );

    if (!canSeeGlobal && !canSeeDepartment) {
      return const _EmptyReportsState();
    }

    final globalReport = reports.cast<MonthlyGrowthReport?>().firstWhere(
      (report) => report?.isGlobal ?? false,
      orElse: () => null,
    );
    final departmentReports = reports
        .where((report) => !report.isGlobal)
        .toList();

    late final MonthlyGrowthReport summaryReport;
    late final List<MonthlyGrowthReport> visibleReports;
    late final String scopeText;

    if (canSeeGlobal) {
      summaryReport = globalReport ?? departmentReports.first;
      visibleReports = departmentReports;
      scopeText = 'Vista global para Gerencia o Admin';
    } else {
      final departmentId = currentUser.accessProfile.assignedDepartmentId;
      visibleReports = departmentReports
          .where((report) => report.departmentId == departmentId)
          .toList(growable: false);
      summaryReport = visibleReports.first;
      scopeText =
          'Vista filtrada a ${currentUser.accessProfile.assignedDepartmentName ?? 'tu departamento'}';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Dashboard de Reportes',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            Chip(label: Text(scopeText)),
          ],
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            _MetricCard(
              title: 'Nuevos',
              value: '${summaryReport.newFollowers}',
              tone: const Color(0xFFDCFCE7),
            ),
            _MetricCard(
              title: 'Bajas',
              value: '${summaryReport.departures}',
              tone: const Color(0xFFFEE2E2),
            ),
            _MetricCard(
              title: 'Pendientes',
              value: '${summaryReport.pendingApprovals}',
              tone: const Color(0xFFFEF3C7),
            ),
            _MetricCard(
              title: 'Seguidores activos',
              value: '${summaryReport.activeFollowers}',
              tone: const Color(0xFFDBEAFE),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text('Detalle por area', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        ...visibleReports.map(
          (report) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _ReportRow(report: report),
          ),
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.title,
    required this.value,
    required this.tone,
  });

  final String title;
  final String value;
  final Color tone;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: tone,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _ReportRow extends StatelessWidget {
  const _ReportRow({required this.report});

  final MonthlyGrowthReport report;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  report.scopeLabel,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  'Crecimiento neto: ${report.netGrowth}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          Chip(label: Text('Pendientes ${report.pendingApprovals}')),
        ],
      ),
    );
  }
}

class _EmptyReportsState extends StatelessWidget {
  const _EmptyReportsState();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: const Text(
        'No tienes acceso a reportes con la configuracion actual.',
      ),
    );
  }
}
