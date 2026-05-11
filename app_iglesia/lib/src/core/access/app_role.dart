import 'package:app_iglesia/src/core/access/module_key.dart';

enum AppRole { admin, manager, departmentLeader, host, presenter }

extension AppRoleX on AppRole {
  String get code {
    switch (this) {
      case AppRole.admin:
        return 'admin';
      case AppRole.manager:
        return 'manager';
      case AppRole.departmentLeader:
        return 'department_leader';
      case AppRole.host:
        return 'host';
      case AppRole.presenter:
        return 'presenter';
    }
  }

  String get label {
    switch (this) {
      case AppRole.admin:
        return 'Admin';
      case AppRole.manager:
        return 'Gerente';
      case AppRole.departmentLeader:
        return 'Lider de Departamento';
      case AppRole.host:
        return 'Anfitrion';
      case AppRole.presenter:
        return 'Presentador';
    }
  }

  String get description {
    switch (this) {
      case AppRole.admin:
        return 'Control total y configuracion de modulos.';
      case AppRole.manager:
        return 'Reportes mensuales globales y crecimiento.';
      case AppRole.departmentLeader:
        return 'Gestion de seguidores y reportes por area.';
      case AppRole.host:
        return 'Registro rapido de nuevas visitas.';
      case AppRole.presenter:
        return 'Bienvenida en tiempo real.';
    }
  }

  int get hierarchyLevel {
    switch (this) {
      case AppRole.admin:
        return 100;
      case AppRole.manager:
        return 80;
      case AppRole.departmentLeader:
        return 60;
      case AppRole.host:
        return 40;
      case AppRole.presenter:
        return 30;
    }
  }

  bool get canConfigureModules => this == AppRole.admin;

  bool get canViewGlobalReports =>
      this == AppRole.admin || this == AppRole.manager;

  bool get canViewDepartmentReports => this == AppRole.departmentLeader;

  bool get canManageFollowers => this == AppRole.departmentLeader;

  bool get canRegisterVisits => this == AppRole.host;

  bool get canViewRealtimeWelcome => this == AppRole.presenter;

  bool get requiresDepartment => this == AppRole.departmentLeader;

  List<ModuleKey> get defaultModules {
    switch (this) {
      case AppRole.admin:
        return const [
          ModuleKey.executiveOverview,
          ModuleKey.reportsDashboard,
          ModuleKey.moduleConfiguration,
        ];
      case AppRole.manager:
        return const [ModuleKey.reportsDashboard];
      case AppRole.departmentLeader:
        return const [ModuleKey.reportsDashboard, ModuleKey.followersHub];
      case AppRole.host:
        return const [ModuleKey.visitIntake];
      case AppRole.presenter:
        return const [ModuleKey.liveWelcome];
    }
  }
}

AppRole? appRoleFromCode(String code) {
  for (final role in AppRole.values) {
    if (role.code == code) {
      return role;
    }
  }

  return null;
}
