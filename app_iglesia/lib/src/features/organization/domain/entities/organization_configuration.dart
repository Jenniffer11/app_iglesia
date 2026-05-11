import 'package:app_iglesia/src/core/access/app_role.dart';
import 'package:app_iglesia/src/core/access/department_unit.dart';
import 'package:app_iglesia/src/core/access/module_key.dart';

enum OrganizationKind { church, company }

extension OrganizationKindX on OrganizationKind {
  String get label {
    switch (this) {
      case OrganizationKind.church:
        return 'Iglesia';
      case OrganizationKind.company:
        return 'Empresa';
    }
  }

  String get subtitle {
    switch (this) {
      case OrganizationKind.church:
        return 'Seguimiento, visitas y crecimiento en una sola consola.';
      case OrganizationKind.company:
        return 'Equipos, reportes y operacion en una sola consola.';
    }
  }
}

class OrganizationConfiguration {
  const OrganizationConfiguration({
    required this.id,
    required this.name,
    required this.kind,
    required this.adminEmail,
    required this.departments,
    required this.activeRoles,
    required this.activeModules,
    this.headline = 'Una plataforma SaaS para personas, reportes y operacion.',
  });

  final String id;
  final String name;
  final OrganizationKind kind;
  final String adminEmail;
  final String headline;
  final List<DepartmentUnit> departments;
  final List<AppRole> activeRoles;
  final List<ModuleKey> activeModules;

  bool isRoleActive(AppRole role) => activeRoles.contains(role);

  bool isModuleActive(ModuleKey module) => activeModules.contains(module);

  DepartmentUnit? findDepartmentById(String? departmentId) {
    if (departmentId == null) {
      return null;
    }

    for (final department in departments) {
      if (department.id == departmentId) {
        return department;
      }
    }

    return null;
  }

  OrganizationConfiguration copyWith({
    String? id,
    String? name,
    OrganizationKind? kind,
    String? adminEmail,
    String? headline,
    List<DepartmentUnit>? departments,
    List<AppRole>? activeRoles,
    List<ModuleKey>? activeModules,
  }) {
    return OrganizationConfiguration(
      id: id ?? this.id,
      name: name ?? this.name,
      kind: kind ?? this.kind,
      adminEmail: adminEmail ?? this.adminEmail,
      headline: headline ?? this.headline,
      departments: departments ?? this.departments,
      activeRoles: activeRoles ?? this.activeRoles,
      activeModules: activeModules ?? this.activeModules,
    );
  }
}
