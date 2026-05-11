import 'package:app_iglesia/src/core/access/app_role.dart';
import 'package:app_iglesia/src/core/access/module_key.dart';
import 'package:app_iglesia/src/features/auth/domain/entities/app_user.dart';
import 'package:app_iglesia/src/features/members/domain/entities/member.dart';
import 'package:app_iglesia/src/features/members/domain/enums/member_status.dart';
import 'package:app_iglesia/src/features/members/domain/enums/visit_status.dart';
import 'package:app_iglesia/src/features/notifications/domain/entities/notification_event.dart';
import 'package:app_iglesia/src/features/organization/domain/entities/organization_configuration.dart';
import 'package:app_iglesia/src/features/reports/domain/entities/monthly_growth_report.dart';
import 'package:app_iglesia/src/features/reports/presentation/pages/reports_dashboard_page.dart';
import 'package:flutter/material.dart';

class MainDashboardPage extends StatefulWidget {
  const MainDashboardPage({
    required this.configuration,
    required this.currentUser,
    required this.availableUsers,
    required this.reports,
    required this.followers,
    required this.notifications,
    required this.onUserChanged,
    required this.onRoleToggle,
    required this.onModuleToggle,
    super.key,
  });

  final OrganizationConfiguration configuration;
  final AppUser currentUser;
  final List<AppUser> availableUsers;
  final List<MonthlyGrowthReport> reports;
  final List<Member> followers;
  final List<NotificationEvent> notifications;
  final ValueChanged<AppUser> onUserChanged;
  final void Function(AppRole role, bool isEnabled) onRoleToggle;
  final void Function(ModuleKey module, bool isEnabled) onModuleToggle;

  @override
  State<MainDashboardPage> createState() => _MainDashboardPageState();
}

class _MainDashboardPageState extends State<MainDashboardPage> {
  ModuleKey? _selectedModule;

  @override
  void initState() {
    super.initState();
    final modules = _availableModules();
    _selectedModule = modules.isEmpty ? null : modules.first;
  }

  @override
  void didUpdateWidget(covariant MainDashboardPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    final modules = _availableModules();
    if (_selectedModule == null || !modules.contains(_selectedModule)) {
      _selectedModule = modules.isEmpty ? null : modules.first;
    }
  }

  List<ModuleKey> _availableModules() {
    final modules = <ModuleKey>[];
    final seen = <ModuleKey>{};
    final roles = [...widget.currentUser.accessProfile.roles]
      ..sort((a, b) => b.hierarchyLevel.compareTo(a.hierarchyLevel));

    for (final role in roles) {
      if (!widget.configuration.isRoleActive(role)) {
        continue;
      }

      for (final module in role.defaultModules) {
        if (widget.configuration.isModuleActive(module) && seen.add(module)) {
          modules.add(module);
        }
      }
    }

    modules.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return modules;
  }

  @override
  Widget build(BuildContext context) {
    final modules = _availableModules();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              _DashboardHeader(
                configuration: widget.configuration,
                currentUser: widget.currentUser,
                availableUsers: widget.availableUsers,
                onUserChanged: widget.onUserChanged,
              ),
              const SizedBox(height: 20),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isWide = constraints.maxWidth >= 1080;

                    if (isWide) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _Sidebar(
                            modules: modules,
                            selectedModule: _selectedModule,
                            onSelect: (module) {
                              setState(() {
                                _selectedModule = module;
                              });
                            },
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: _ContentPanel(child: _buildContent(modules)),
                          ),
                        ],
                      );
                    }

                    return Column(
                      children: [
                        _MobileModulePicker(
                          modules: modules,
                          selectedModule: _selectedModule,
                          onSelect: (module) {
                            setState(() {
                              _selectedModule = module;
                            });
                          },
                        ),
                        const SizedBox(height: 16),
                        Expanded(
                          child: _ContentPanel(child: _buildContent(modules)),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(List<ModuleKey> modules) {
    if (modules.isEmpty || _selectedModule == null) {
      return const _EmptyModuleState();
    }

    switch (_selectedModule!) {
      case ModuleKey.executiveOverview:
        return _ExecutiveOverview(
          configuration: widget.configuration,
          currentUser: widget.currentUser,
        );
      case ModuleKey.reportsDashboard:
        return ReportsDashboardPage(
          currentUser: widget.currentUser,
          configuration: widget.configuration,
          reports: widget.reports,
        );
      case ModuleKey.followersHub:
        return _FollowersHub(
          currentUser: widget.currentUser,
          followers: widget.followers,
        );
      case ModuleKey.visitIntake:
        return _VisitIntakePanel(currentUser: widget.currentUser);
      case ModuleKey.liveWelcome:
        return _LiveWelcomePanel(notifications: widget.notifications);
      case ModuleKey.moduleConfiguration:
        return _ModuleConfigurationPanel(
          configuration: widget.configuration,
          onRoleToggle: widget.onRoleToggle,
          onModuleToggle: widget.onModuleToggle,
        );
    }
  }
}

class _DashboardHeader extends StatelessWidget {
  const _DashboardHeader({
    required this.configuration,
    required this.currentUser,
    required this.availableUsers,
    required this.onUserChanged,
  });

  final OrganizationConfiguration configuration;
  final AppUser currentUser;
  final List<AppUser> availableUsers;
  final ValueChanged<AppUser> onUserChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          runAlignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 16,
          runSpacing: 16,
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 580),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    configuration.name,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 6),
                  Text(configuration.headline),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Chip(label: Text(configuration.kind.label)),
                      Chip(
                        label: Text(
                          currentUser.accessProfile.primaryRole?.label ??
                              'Sin rol',
                        ),
                      ),
                      Chip(
                        label: Text(
                          currentUser.accessProfile.assignedDepartmentName ??
                              'Sin departamento',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 260,
              child: DropdownButtonFormField<AppUser>(
                initialValue: currentUser,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Vista simulada'),
                items: availableUsers
                    .map(
                      (user) => DropdownMenuItem(
                        value: user,
                        child: Text(
                          '${user.displayName} · ${user.accessProfile.primaryRole?.label ?? ''}',
                        ),
                      ),
                    )
                    .toList(growable: false),
                onChanged: (user) {
                  if (user != null) {
                    onUserChanged(user);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Sidebar extends StatelessWidget {
  const _Sidebar({
    required this.modules,
    required this.selectedModule,
    required this.onSelect,
  });

  final List<ModuleKey> modules;
  final ModuleKey? selectedModule;
  final ValueChanged<ModuleKey> onSelect;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Menu activo', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          ...modules.map(
            (module) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _MenuButton(
                module: module,
                isSelected: selectedModule == module,
                onTap: () => onSelect(module),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MobileModulePicker extends StatelessWidget {
  const _MobileModulePicker({
    required this.modules,
    required this.selectedModule,
    required this.onSelect,
  });

  final List<ModuleKey> modules;
  final ModuleKey? selectedModule;
  final ValueChanged<ModuleKey> onSelect;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: modules
            .map(
              (module) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  selected: selectedModule == module,
                  label: Text(module.label),
                  onSelected: (_) => onSelect(module),
                ),
              ),
            )
            .toList(growable: false),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  const _MenuButton({
    required this.module,
    required this.isSelected,
    required this.onTap,
  });

  final ModuleKey module;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Ink(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFDBEAFE) : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF93C5FD)
                : const Color(0xFFE2E8F0),
          ),
        ),
        child: Row(
          children: [
            Icon(_iconForModule(module)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(module.label),
                  const SizedBox(height: 4),
                  Text(
                    module.description,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _iconForModule(ModuleKey module) {
    switch (module) {
      case ModuleKey.executiveOverview:
        return Icons.space_dashboard_outlined;
      case ModuleKey.reportsDashboard:
        return Icons.auto_graph_outlined;
      case ModuleKey.followersHub:
        return Icons.groups_outlined;
      case ModuleKey.visitIntake:
        return Icons.fact_check_outlined;
      case ModuleKey.liveWelcome:
        return Icons.campaign_outlined;
      case ModuleKey.moduleConfiguration:
        return Icons.tune_outlined;
    }
  }
}

class _ContentPanel extends StatelessWidget {
  const _ContentPanel({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: SingleChildScrollView(child: child),
    );
  }
}

class _ExecutiveOverview extends StatelessWidget {
  const _ExecutiveOverview({
    required this.configuration,
    required this.currentUser,
  });

  final OrganizationConfiguration configuration;
  final AppUser currentUser;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Resumen Ejecutivo',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        Text(
          'El dashboard principal desaparece o aparece segun roles y modulos activos definidos por el admin.',
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _OverviewCard(
              title: 'Roles activos',
              value: '${configuration.activeRoles.length}',
            ),
            _OverviewCard(
              title: 'Modulos activos',
              value: '${configuration.activeModules.length}',
            ),
            _OverviewCard(
              title: 'Departamentos',
              value: '${configuration.departments.length}',
            ),
            _OverviewCard(
              title: 'Vista actual',
              value: currentUser.accessProfile.primaryRole?.label ?? 'Sin rol',
            ),
          ],
        ),
      ],
    );
  }
}

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 210,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title),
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

class _FollowersHub extends StatelessWidget {
  const _FollowersHub({required this.currentUser, required this.followers});

  final AppUser currentUser;
  final List<Member> followers;

  @override
  Widget build(BuildContext context) {
    final departmentId = currentUser.accessProfile.assignedDepartmentId;
    final filteredFollowers = followers
        .where((member) => member.departmentId == departmentId)
        .toList(growable: false);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Seguidores', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text(
          'El lider de departamento solo gestiona a las personas de su area.',
        ),
        const SizedBox(height: 20),
        ...filteredFollowers.map(
          (member) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Row(
                children: [
                  CircleAvatar(child: Text(member.firstNames.characters.first)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          member.fullName,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          member.visitStatus.label,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  Chip(label: Text(member.status.label)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _VisitIntakePanel extends StatelessWidget {
  const _VisitIntakePanel({required this.currentUser});

  final AppUser currentUser;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Registro de nuevas visitas',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        Text(
          'Vista exclusiva para anfitrion. Solo se muestra el formulario operativo.',
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: const [
            SizedBox(
              width: 280,
              child: TextField(
                decoration: InputDecoration(labelText: 'Nombres'),
              ),
            ),
            SizedBox(
              width: 280,
              child: TextField(
                decoration: InputDecoration(labelText: 'Apellidos'),
              ),
            ),
            SizedBox(
              width: 280,
              child: TextField(
                decoration: InputDecoration(labelText: 'Telefono'),
              ),
            ),
            SizedBox(
              width: 280,
              child: TextField(
                decoration: InputDecoration(labelText: 'Quien lo invito'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: () {},
          child: Text(
            'Registrar como ${currentUser.accessProfile.assignedDepartmentName ?? 'Anfitrion'}',
          ),
        ),
      ],
    );
  }
}

class _LiveWelcomePanel extends StatelessWidget {
  const _LiveWelcomePanel({required this.notifications});

  final List<NotificationEvent> notifications;

  @override
  Widget build(BuildContext context) {
    final latest = notifications.first;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Bienvenida en vivo',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        Text(
          'Pensado para conectarse a Firebase o Supabase y reflejar nuevas visitas al instante.',
        ),
        const SizedBox(height: 20),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFF59E0B), Color(0xFFEF4444)],
            ),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'ALERTA EN TIEMPO REAL',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                latest.title,
                style: Theme.of(
                  context,
                ).textTheme.headlineSmall?.copyWith(color: Colors.white),
              ),
              const SizedBox(height: 8),
              Text(latest.body, style: const TextStyle(color: Colors.white)),
              const SizedBox(height: 18),
              Wrap(
                spacing: 10,
                children: [
                  Chip(
                    label: Text(latest.targetDepartmentName ?? 'Bienvenida'),
                  ),
                  Chip(
                    label: Text(
                      latest.enableVibration
                          ? 'Vibracion habilitada'
                          : 'Vibracion desactivada',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ModuleConfigurationPanel extends StatelessWidget {
  const _ModuleConfigurationPanel({
    required this.configuration,
    required this.onRoleToggle,
    required this.onModuleToggle,
  });

  final OrganizationConfiguration configuration;
  final void Function(AppRole role, bool isEnabled) onRoleToggle;
  final void Function(ModuleKey module, bool isEnabled) onModuleToggle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Configuracion dinamica',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        Text(
          'Si un rol no esta activo, sus modulos desaparecen automaticamente del menu.',
        ),
        const SizedBox(height: 24),
        Text('Roles activos', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        ...AppRole.values.map(
          (role) => SwitchListTile(
            value: configuration.isRoleActive(role),
            title: Text(role.label),
            subtitle: Text(role.description),
            onChanged: role == AppRole.admin
                ? null
                : (value) => onRoleToggle(role, value),
          ),
        ),
        const SizedBox(height: 16),
        Text('Modulos activos', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        ...ModuleKey.values.map(
          (module) => SwitchListTile(
            value: configuration.isModuleActive(module),
            title: Text(module.label),
            subtitle: Text(module.description),
            onChanged: (value) => onModuleToggle(module, value),
          ),
        ),
      ],
    );
  }
}

class _EmptyModuleState extends StatelessWidget {
  const _EmptyModuleState();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Sin modulos visibles',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        const Text(
          'La configuracion actual del admin no deja modulos activos para este rol.',
        ),
      ],
    );
  }
}
