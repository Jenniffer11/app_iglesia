import 'package:app_iglesia/src/features/members/domain/enums/member_status.dart';
import 'package:app_iglesia/src/features/members/domain/enums/visit_status.dart';
import 'package:app_iglesia/src/features/members/domain/value_objects/access_profile.dart';
import 'package:app_iglesia/src/features/members/domain/value_objects/parent_info.dart';

class Member {
  const Member({
    required this.id,
    required this.nationalId,
    required this.firstNames,
    required this.lastNames,
    required this.address,
    required this.birthDate,
    required this.phone,
    required this.createdAt,
    required this.updatedAt,
    this.photoUrl,
    this.referenceName,
    this.referenceMemberId,
    this.parents = const [],
    this.departmentId,
    this.departmentName,
    this.accessProfile,
    this.status = MemberStatus.visitor,
    this.visitStatus = VisitStatus.none,
    this.firstVisitAt,
    this.approvedToDepartmentAt,
    this.approvedByDepartmentLeaderId,
    this.deactivatedAt,
    this.registeredByUserId,
    this.notes,
    this.isLegacyRecord = false,
  });

  final String id;
  final String? photoUrl;
  final String nationalId;
  final String firstNames;
  final String lastNames;
  final String address;
  final DateTime birthDate;
  final String phone;
  final String? referenceName;
  final String? referenceMemberId;
  final List<ParentInfo> parents;
  final String? departmentId;
  final String? departmentName;
  final AccessProfile? accessProfile;
  final MemberStatus status;
  final VisitStatus visitStatus;
  final DateTime? firstVisitAt;
  final DateTime? approvedToDepartmentAt;
  final String? approvedByDepartmentLeaderId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deactivatedAt;
  final String? registeredByUserId;
  final String? notes;
  final bool isLegacyRecord;

  String get fullName => '$firstNames $lastNames'.trim();

  bool get isChild => parents.isNotEmpty;

  bool get hasPortalAccess => accessProfile?.canLogin ?? false;

  bool get isPendingDepartmentApproval =>
      status == MemberStatus.pendingApproval ||
      visitStatus == VisitStatus.pendingLeaderApproval;

  bool celebratesBirthdayInMonth(int month) => birthDate.month == month;

  bool belongsToDepartment(String departmentId) =>
      this.departmentId == departmentId;

  Member copyWith({
    String? id,
    String? photoUrl,
    String? nationalId,
    String? firstNames,
    String? lastNames,
    String? address,
    DateTime? birthDate,
    String? phone,
    String? referenceName,
    String? referenceMemberId,
    List<ParentInfo>? parents,
    String? departmentId,
    String? departmentName,
    AccessProfile? accessProfile,
    MemberStatus? status,
    VisitStatus? visitStatus,
    DateTime? firstVisitAt,
    DateTime? approvedToDepartmentAt,
    String? approvedByDepartmentLeaderId,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deactivatedAt,
    String? registeredByUserId,
    String? notes,
    bool? isLegacyRecord,
  }) {
    return Member(
      id: id ?? this.id,
      photoUrl: photoUrl ?? this.photoUrl,
      nationalId: nationalId ?? this.nationalId,
      firstNames: firstNames ?? this.firstNames,
      lastNames: lastNames ?? this.lastNames,
      address: address ?? this.address,
      birthDate: birthDate ?? this.birthDate,
      phone: phone ?? this.phone,
      referenceName: referenceName ?? this.referenceName,
      referenceMemberId: referenceMemberId ?? this.referenceMemberId,
      parents: parents ?? this.parents,
      departmentId: departmentId ?? this.departmentId,
      departmentName: departmentName ?? this.departmentName,
      accessProfile: accessProfile ?? this.accessProfile,
      status: status ?? this.status,
      visitStatus: visitStatus ?? this.visitStatus,
      firstVisitAt: firstVisitAt ?? this.firstVisitAt,
      approvedToDepartmentAt:
          approvedToDepartmentAt ?? this.approvedToDepartmentAt,
      approvedByDepartmentLeaderId:
          approvedByDepartmentLeaderId ?? this.approvedByDepartmentLeaderId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deactivatedAt: deactivatedAt ?? this.deactivatedAt,
      registeredByUserId: registeredByUserId ?? this.registeredByUserId,
      notes: notes ?? this.notes,
      isLegacyRecord: isLegacyRecord ?? this.isLegacyRecord,
    );
  }
}
