import 'package:app_iglesia/src/core/access/app_role.dart';
import 'package:app_iglesia/src/core/access/department_unit.dart';
import 'package:app_iglesia/src/core/access/module_key.dart';
import 'package:app_iglesia/src/features/auth/domain/entities/app_user.dart';
import 'package:app_iglesia/src/features/members/domain/entities/member.dart';
import 'package:app_iglesia/src/features/members/domain/enums/member_status.dart';
import 'package:app_iglesia/src/features/members/domain/enums/visit_status.dart';
import 'package:app_iglesia/src/features/members/domain/value_objects/access_profile.dart';
import 'package:app_iglesia/src/features/notifications/domain/entities/notification_event.dart';
import 'package:app_iglesia/src/features/organization/domain/entities/organization_configuration.dart';
import 'package:app_iglesia/src/features/organization/domain/entities/organization_registration_draft.dart';
import 'package:app_iglesia/src/features/reports/domain/entities/monthly_growth_report.dart';

class AppDemoSeed {
  const AppDemoSeed._();

  static const departments = [
    DepartmentUnit(id: 'welcome', name: 'Bienvenida', category: 'experience'),
    DepartmentUnit(id: 'care', name: 'Seguimiento', category: 'people'),
    DepartmentUnit(id: 'ops', name: 'Operaciones', category: 'operations'),
  ];

  static const registrationDraft = OrganizationRegistrationDraft(
    organizationName: 'Comunidad Nexo',
    adminName: 'Ana Admin',
    adminEmail: 'ana@nexogestion.org',
    kind: OrganizationKind.church,
  );

  static final configuration = OrganizationConfiguration(
    id: 'org-demo',
    name: 'Comunidad Nexo',
    kind: OrganizationKind.church,
    adminEmail: 'ana@nexogestion.org',
    headline:
        'Gestiona personas, visitas y reportes con una experiencia SaaS limpia.',
    departments: departments,
    activeRoles: AppRole.values.toList(growable: false),
    activeModules: ModuleKey.values.toList(growable: false),
  );

  static final users = [
    AppUser(
      id: 'user-admin',
      memberId: 'member-admin',
      displayName: 'Ana Admin',
      accessProfile: const AccessProfile(
        userId: 'user-admin',
        username: 'ana.admin',
        email: 'ana@nexogestion.org',
        roles: [AppRole.admin],
        assignedDepartmentId: 'ops',
        assignedDepartmentName: 'Operaciones',
        invitationAccepted: true,
      ),
      createdAt: DateTime(2026, 5, 1),
    ),
    AppUser(
      id: 'user-manager',
      memberId: 'member-manager',
      displayName: 'Marco Gerente',
      accessProfile: const AccessProfile(
        userId: 'user-manager',
        username: 'marco.manager',
        email: 'marco@nexogestion.org',
        roles: [AppRole.manager],
        invitationAccepted: true,
      ),
      createdAt: DateTime(2026, 5, 1),
    ),
    AppUser(
      id: 'user-leader',
      memberId: 'member-leader',
      displayName: 'Sara Lider',
      accessProfile: const AccessProfile(
        userId: 'user-leader',
        username: 'sara.seguimiento',
        email: 'sara@nexogestion.org',
        roles: [AppRole.departmentLeader],
        assignedDepartmentId: 'care',
        assignedDepartmentName: 'Seguimiento',
        invitationAccepted: true,
      ),
      createdAt: DateTime(2026, 5, 1),
    ),
    AppUser(
      id: 'user-host',
      memberId: 'member-host',
      displayName: 'Joel Anfitrion',
      accessProfile: const AccessProfile(
        userId: 'user-host',
        username: 'joel.host',
        email: 'joel@nexogestion.org',
        roles: [AppRole.host],
        assignedDepartmentId: 'welcome',
        assignedDepartmentName: 'Bienvenida',
        invitationAccepted: true,
      ),
      createdAt: DateTime(2026, 5, 1),
    ),
    AppUser(
      id: 'user-presenter',
      memberId: 'member-presenter',
      displayName: 'Lia Presentadora',
      accessProfile: const AccessProfile(
        userId: 'user-presenter',
        username: 'lia.presenter',
        email: 'lia@nexogestion.org',
        roles: [AppRole.presenter],
        assignedDepartmentId: 'welcome',
        assignedDepartmentName: 'Bienvenida',
        invitationAccepted: true,
      ),
      createdAt: DateTime(2026, 5, 1),
    ),
  ];

  static final followers = [
    Member(
      id: 'm-100',
      nationalId: '0912345678',
      firstNames: 'Carla',
      lastNames: 'Mena',
      address: 'Norte 14',
      birthDate: DateTime(1998, 5, 18),
      phone: '099111222',
      departmentId: 'care',
      departmentName: 'Seguimiento',
      status: MemberStatus.active,
      visitStatus: VisitStatus.approvedToDepartment,
      firstVisitAt: DateTime(2026, 4, 20),
      createdAt: DateTime(2026, 4, 20),
      updatedAt: DateTime(2026, 5, 8),
    ),
    Member(
      id: 'm-101',
      nationalId: '0922334455',
      firstNames: 'Ruben',
      lastNames: 'Lopez',
      address: 'Centro 8',
      birthDate: DateTime(2001, 6, 2),
      phone: '098111222',
      departmentId: 'care',
      departmentName: 'Seguimiento',
      status: MemberStatus.pendingApproval,
      visitStatus: VisitStatus.pendingLeaderApproval,
      firstVisitAt: DateTime(2026, 5, 4),
      createdAt: DateTime(2026, 5, 4),
      updatedAt: DateTime(2026, 5, 9),
    ),
    Member(
      id: 'm-102',
      nationalId: '0933556677',
      firstNames: 'Daniela',
      lastNames: 'Vera',
      address: 'Sur 3',
      birthDate: DateTime(1994, 5, 25),
      phone: '097123456',
      departmentId: 'welcome',
      departmentName: 'Bienvenida',
      status: MemberStatus.active,
      visitStatus: VisitStatus.notifiedToPresenter,
      firstVisitAt: DateTime(2026, 5, 9),
      createdAt: DateTime(2026, 5, 9),
      updatedAt: DateTime(2026, 5, 9),
    ),
  ];

  static final reports = [
    MonthlyGrowthReport(
      month: DateTime(2026, 5, 1),
      newFollowers: 28,
      departures: 5,
      pendingApprovals: 7,
      activeFollowers: 286,
    ),
    MonthlyGrowthReport(
      month: DateTime(2026, 5, 1),
      newFollowers: 11,
      departures: 2,
      pendingApprovals: 4,
      activeFollowers: 124,
      departmentId: 'care',
      departmentName: 'Seguimiento',
    ),
    MonthlyGrowthReport(
      month: DateTime(2026, 5, 1),
      newFollowers: 9,
      departures: 1,
      pendingApprovals: 2,
      activeFollowers: 67,
      departmentId: 'welcome',
      departmentName: 'Bienvenida',
    ),
    MonthlyGrowthReport(
      month: DateTime(2026, 5, 1),
      newFollowers: 8,
      departures: 2,
      pendingApprovals: 1,
      activeFollowers: 95,
      departmentId: 'ops',
      departmentName: 'Operaciones',
    ),
  ];

  static final notifications = [
    NotificationEvent(
      id: 'notif-1',
      title: 'Nueva visita registrada',
      body: 'Carla Mena acaba de ser registrada desde Bienvenida.',
      createdAt: DateTime(2026, 5, 10, 9, 20),
      targetRole: AppRole.presenter,
      targetDepartmentId: 'welcome',
      targetDepartmentName: 'Bienvenida',
      requiresBlinkingIndicator: true,
      enableVibration: true,
    ),
  ];

  static String headlineForKind(OrganizationKind kind) {
    switch (kind) {
      case OrganizationKind.church:
        return 'Gestiona personas, visitas y reportes con una experiencia SaaS limpia.';
      case OrganizationKind.company:
        return 'Coordina equipos, operaciones y crecimiento desde una sola consola.';
    }
  }
}
