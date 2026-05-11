class AttendanceRecord {
  const AttendanceRecord({
    required this.id,
    required this.memberId,
    required this.departmentId,
    required this.departmentName,
    required this.recordedByUserId,
    required this.recordedAt,
    this.wasPresent = true,
  });

  final String id;
  final String memberId;
  final String departmentId;
  final String departmentName;
  final String recordedByUserId;
  final DateTime recordedAt;
  final bool wasPresent;
}
