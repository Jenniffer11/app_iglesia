import 'package:app_iglesia/src/core/access/app_role.dart';

class UserInvitation {
  const UserInvitation({
    required this.id,
    required this.email,
    required this.roles,
    required this.invitedByAdminId,
    required this.invitedAt,
    required this.expiresAt,
    this.assignedDepartmentId,
    this.assignedDepartmentName,
    this.username,
    this.acceptedAt,
  });

  final String id;
  final String email;
  final List<AppRole> roles;
  final String invitedByAdminId;
  final DateTime invitedAt;
  final DateTime expiresAt;
  final String? assignedDepartmentId;
  final String? assignedDepartmentName;
  final String? username;
  final DateTime? acceptedAt;

  bool get isAccepted => acceptedAt != null;
  bool get isExpired => DateTime.now().isAfter(expiresAt);
}
