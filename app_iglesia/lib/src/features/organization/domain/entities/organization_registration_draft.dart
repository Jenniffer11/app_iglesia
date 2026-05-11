import 'package:app_iglesia/src/features/organization/domain/entities/organization_configuration.dart';

class OrganizationRegistrationDraft {
  const OrganizationRegistrationDraft({
    required this.organizationName,
    required this.adminName,
    required this.adminEmail,
    required this.kind,
  });

  final String organizationName;
  final String adminName;
  final String adminEmail;
  final OrganizationKind kind;

  OrganizationRegistrationDraft copyWith({
    String? organizationName,
    String? adminName,
    String? adminEmail,
    OrganizationKind? kind,
  }) {
    return OrganizationRegistrationDraft(
      organizationName: organizationName ?? this.organizationName,
      adminName: adminName ?? this.adminName,
      adminEmail: adminEmail ?? this.adminEmail,
      kind: kind ?? this.kind,
    );
  }
}
