import 'package:app_iglesia/src/features/members/domain/entities/member.dart';

abstract class MemberRepository {
  Future<void> saveMember(Member member);

  Stream<List<Member>> watchMonthVisitors(DateTime month);

  Stream<List<Member>> watchDepartmentMembers(String departmentId);

  Future<void> approveVisitor({
    required String memberId,
    required String departmentId,
    required String approvedByLeaderId,
  });
}
