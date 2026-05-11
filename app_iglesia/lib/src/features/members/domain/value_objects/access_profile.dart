import 'package:app_iglesia/src/core/access/app_role.dart';

class AccessProfile {
  const AccessProfile({
    required this.username,
    required this.email,
    required this.roles,
    this.userId,
    this.assignedDepartmentId,
    this.assignedDepartmentName,
    this.invitedAt,
    this.lastLoginAt,
    this.invitationAccepted = false,
    this.isActive = true,
  });

  final String? userId;
  final String username;
  final String email;
  final List<AppRole> roles;
  final String? assignedDepartmentId;
  final String? assignedDepartmentName;
  final DateTime? invitedAt;
  final DateTime? lastLoginAt;
  final bool invitationAccepted;
  final bool isActive;

  bool get canLogin => isActive && roles.isNotEmpty;

  AppRole? get primaryRole => roles.isEmpty ? null : roles.first;

  bool hasRole(AppRole role) => roles.contains(role);

  bool get canSeeGlobalReports =>
      roles.any((role) => role.canViewGlobalReports);

  bool get canSeeDepartmentReports =>
      roles.any((role) => role.canViewDepartmentReports);

  bool leadsDepartment(String departmentId) =>
      roles.contains(AppRole.departmentLeader) &&
      assignedDepartmentId == departmentId;
}
