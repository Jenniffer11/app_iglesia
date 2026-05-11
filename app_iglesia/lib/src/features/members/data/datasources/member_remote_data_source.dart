import 'package:app_iglesia/src/features/members/data/models/member_model.dart';

abstract class MemberRemoteDataSource {
  Future<void> saveMember(MemberModel member);

  Stream<List<MemberModel>> watchMonthVisitors(DateTime month);

  Stream<List<MemberModel>> watchDepartmentMembers(String departmentId);

  Future<void> approveVisitor({
    required String memberId,
    required String departmentId,
    required String approvedByLeaderId,
  });
}
