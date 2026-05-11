import 'dart:convert';

import 'package:app_iglesia/src/core/access/app_role.dart';
import 'package:app_iglesia/src/features/members/domain/entities/member.dart';
import 'package:app_iglesia/src/features/members/domain/enums/member_status.dart';
import 'package:app_iglesia/src/features/members/domain/enums/visit_status.dart';
import 'package:app_iglesia/src/features/members/domain/value_objects/access_profile.dart';
import 'package:app_iglesia/src/features/members/domain/value_objects/parent_info.dart';

class MemberModel extends Member {
  const MemberModel({
    required super.id,
    required super.nationalId,
    required super.firstNames,
    required super.lastNames,
    required super.address,
    required super.birthDate,
    required super.phone,
    required super.createdAt,
    required super.updatedAt,
    super.photoUrl,
    super.referenceName,
    super.referenceMemberId,
    super.parents,
    super.departmentId,
    super.departmentName,
    super.accessProfile,
    super.status,
    super.visitStatus,
    super.firstVisitAt,
    super.approvedToDepartmentAt,
    super.approvedByDepartmentLeaderId,
    super.deactivatedAt,
    super.registeredByUserId,
    super.notes,
    super.isLegacyRecord,
  });

  factory MemberModel.fromEntity(Member member) {
    return MemberModel(
      id: member.id,
      photoUrl: member.photoUrl,
      nationalId: member.nationalId,
      firstNames: member.firstNames,
      lastNames: member.lastNames,
      address: member.address,
      birthDate: member.birthDate,
      phone: member.phone,
      referenceName: member.referenceName,
      referenceMemberId: member.referenceMemberId,
      parents: List<ParentInfo>.from(member.parents),
      departmentId: member.departmentId,
      departmentName: member.departmentName,
      accessProfile: member.accessProfile,
      status: member.status,
      visitStatus: member.visitStatus,
      firstVisitAt: member.firstVisitAt,
      approvedToDepartmentAt: member.approvedToDepartmentAt,
      approvedByDepartmentLeaderId: member.approvedByDepartmentLeaderId,
      createdAt: member.createdAt,
      updatedAt: member.updatedAt,
      deactivatedAt: member.deactivatedAt,
      registeredByUserId: member.registeredByUserId,
      notes: member.notes,
      isLegacyRecord: member.isLegacyRecord,
    );
  }

  factory MemberModel.fromJson(String source) {
    return MemberModel.fromMap(jsonDecode(source) as Map<String, dynamic>);
  }

  factory MemberModel.fromMap(Map<String, dynamic> map) {
    return MemberModel(
      id: map['id'] as String? ?? '',
      photoUrl: map['photoUrl'] as String?,
      nationalId: map['nationalId'] as String? ?? '',
      firstNames: map['firstNames'] as String? ?? '',
      lastNames: map['lastNames'] as String? ?? '',
      address: map['address'] as String? ?? '',
      birthDate: _readDate(map['birthDate']) ?? DateTime(2000),
      phone: map['phone'] as String? ?? '',
      referenceName: map['referenceName'] as String?,
      referenceMemberId: map['referenceMemberId'] as String?,
      parents: _readParents(map['parents']),
      departmentId:
          map['departmentId'] as String? ?? map['ministry'] as String?,
      departmentName: map['departmentName'] as String?,
      accessProfile: _readAccessProfile(map['accessProfile']),
      status:
          memberStatusFromCode(map['status'] as String? ?? '') ??
          MemberStatus.visitor,
      visitStatus:
          visitStatusFromCode(map['visitStatus'] as String? ?? '') ??
          VisitStatus.none,
      firstVisitAt: _readDate(map['firstVisitAt']),
      approvedToDepartmentAt: _readDate(
        map['approvedToDepartmentAt'] ?? map['approvedToMinistryAt'],
      ),
      approvedByDepartmentLeaderId:
          map['approvedByDepartmentLeaderId'] as String? ??
          map['approvedByLeaderId'] as String?,
      createdAt: _readDate(map['createdAt']) ?? DateTime.now(),
      updatedAt: _readDate(map['updatedAt']) ?? DateTime.now(),
      deactivatedAt: _readDate(map['deactivatedAt']),
      registeredByUserId: map['registeredByUserId'] as String?,
      notes: map['notes'] as String?,
      isLegacyRecord: map['isLegacyRecord'] as bool? ?? false,
    );
  }

  Member toEntity() {
    return Member(
      id: id,
      photoUrl: photoUrl,
      nationalId: nationalId,
      firstNames: firstNames,
      lastNames: lastNames,
      address: address,
      birthDate: birthDate,
      phone: phone,
      referenceName: referenceName,
      referenceMemberId: referenceMemberId,
      parents: List<ParentInfo>.from(parents),
      departmentId: departmentId,
      departmentName: departmentName,
      accessProfile: accessProfile,
      status: status,
      visitStatus: visitStatus,
      firstVisitAt: firstVisitAt,
      approvedToDepartmentAt: approvedToDepartmentAt,
      approvedByDepartmentLeaderId: approvedByDepartmentLeaderId,
      createdAt: createdAt,
      updatedAt: updatedAt,
      deactivatedAt: deactivatedAt,
      registeredByUserId: registeredByUserId,
      notes: notes,
      isLegacyRecord: isLegacyRecord,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'photoUrl': photoUrl,
      'nationalId': nationalId,
      'firstNames': firstNames,
      'lastNames': lastNames,
      'address': address,
      'birthDate': birthDate.toIso8601String(),
      'phone': phone,
      'referenceName': referenceName,
      'referenceMemberId': referenceMemberId,
      'parents': parents.map(_parentToMap).toList(growable: false),
      'departmentId': departmentId,
      'departmentName': departmentName,
      'accessProfile': _accessProfileToMap(accessProfile),
      'status': status.code,
      'visitStatus': visitStatus.code,
      'firstVisitAt': firstVisitAt?.toIso8601String(),
      'approvedToDepartmentAt': approvedToDepartmentAt?.toIso8601String(),
      'approvedByDepartmentLeaderId': approvedByDepartmentLeaderId,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'deactivatedAt': deactivatedAt?.toIso8601String(),
      'registeredByUserId': registeredByUserId,
      'notes': notes,
      'isLegacyRecord': isLegacyRecord,
    };
  }

  String toJson() => jsonEncode(toMap());

  static DateTime? _readDate(dynamic value) {
    if (value == null) {
      return null;
    }

    if (value is DateTime) {
      return value;
    }

    if (value is int) {
      return DateTime.fromMillisecondsSinceEpoch(value);
    }

    if (value is String && value.isNotEmpty) {
      return DateTime.tryParse(value);
    }

    return null;
  }

  static List<ParentInfo> _readParents(dynamic value) {
    if (value is! List) {
      return const [];
    }

    return value
        .whereType<Map>()
        .map(
          (parent) => ParentInfo(
            fullName: parent['fullName'] as String? ?? '',
            relationship: parent['relationship'] as String? ?? '',
            phone: parent['phone'] as String? ?? '',
          ),
        )
        .toList(growable: false);
  }

  static Map<String, dynamic> _parentToMap(ParentInfo parent) {
    return {
      'fullName': parent.fullName,
      'relationship': parent.relationship,
      'phone': parent.phone,
    };
  }

  static AccessProfile? _readAccessProfile(dynamic value) {
    if (value is! Map) {
      return null;
    }

    final roles = (value['roles'] as List<dynamic>? ?? const [])
        .whereType<String>()
        .map(appRoleFromCode)
        .whereType<AppRole>()
        .toList(growable: false);

    return AccessProfile(
      userId: value['userId'] as String?,
      username: value['username'] as String? ?? '',
      email: value['email'] as String? ?? '',
      roles: roles,
      assignedDepartmentId:
          value['assignedDepartmentId'] as String? ??
          value['assignedMinistry'] as String?,
      assignedDepartmentName: value['assignedDepartmentName'] as String?,
      invitedAt: _readDate(value['invitedAt']),
      lastLoginAt: _readDate(value['lastLoginAt']),
      invitationAccepted: value['invitationAccepted'] as bool? ?? false,
      isActive: value['isActive'] as bool? ?? true,
    );
  }

  static Map<String, dynamic>? _accessProfileToMap(AccessProfile? profile) {
    if (profile == null) {
      return null;
    }

    return {
      'userId': profile.userId,
      'username': profile.username,
      'email': profile.email,
      'roles': profile.roles.map((role) => role.code).toList(growable: false),
      'assignedDepartmentId': profile.assignedDepartmentId,
      'assignedDepartmentName': profile.assignedDepartmentName,
      'invitedAt': profile.invitedAt?.toIso8601String(),
      'lastLoginAt': profile.lastLoginAt?.toIso8601String(),
      'invitationAccepted': profile.invitationAccepted,
      'isActive': profile.isActive,
    };
  }
}
