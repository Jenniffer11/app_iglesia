import 'package:app_iglesia/src/features/members/domain/value_objects/access_profile.dart';

class AppUser {
  const AppUser({
    required this.id,
    required this.memberId,
    required this.displayName,
    required this.accessProfile,
    required this.createdAt,
  });

  final String id;
  final String memberId;
  final String displayName;
  final AccessProfile accessProfile;
  final DateTime createdAt;

  bool get canLogin => accessProfile.canLogin;
}
