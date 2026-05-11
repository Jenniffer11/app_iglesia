import 'package:app_iglesia/src/features/members/data/datasources/member_remote_data_source.dart';
import 'package:app_iglesia/src/features/members/data/models/member_model.dart';
import 'package:app_iglesia/src/features/members/domain/entities/member.dart';
import 'package:app_iglesia/src/features/members/domain/repositories/member_repository.dart';

class MemberRepositoryImpl implements MemberRepository {
  MemberRepositoryImpl(this.remoteDataSource);

  final MemberRemoteDataSource remoteDataSource;

  @override
  Future<void> saveMember(Member member) {
    return remoteDataSource.saveMember(MemberModel.fromEntity(member));
  }

  @override
  Stream<List<Member>> watchMonthVisitors(DateTime month) {
    return remoteDataSource
        .watchMonthVisitors(month)
        .map(
          (members) => members
              .map((member) => member.toEntity())
              .toList(growable: false),
        );
  }

  @override
  Stream<List<Member>> watchDepartmentMembers(String departmentId) {
    return remoteDataSource
        .watchDepartmentMembers(departmentId)
        .map(
          (members) => members
              .map((member) => member.toEntity())
              .toList(growable: false),
        );
  }

  @override
  Future<void> approveVisitor({
    required String memberId,
    required String departmentId,
    required String approvedByLeaderId,
  }) {
    return remoteDataSource.approveVisitor(
      memberId: memberId,
      departmentId: departmentId,
      approvedByLeaderId: approvedByLeaderId,
    );
  }
}
