import 'package:app_iglesia/src/core/access/app_role.dart';

class NotificationEvent {
  const NotificationEvent({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
    this.targetRole,
    this.targetDepartmentId,
    this.targetDepartmentName,
    this.requiresBlinkingIndicator = false,
    this.enableVibration = false,
  });

  final String id;
  final String title;
  final String body;
  final DateTime createdAt;
  final AppRole? targetRole;
  final String? targetDepartmentId;
  final String? targetDepartmentName;
  final bool requiresBlinkingIndicator;
  final bool enableVibration;
}
