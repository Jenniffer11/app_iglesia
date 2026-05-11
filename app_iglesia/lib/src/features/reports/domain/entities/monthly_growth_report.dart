class MonthlyGrowthReport {
  const MonthlyGrowthReport({
    required this.month,
    required this.newFollowers,
    required this.departures,
    required this.pendingApprovals,
    required this.activeFollowers,
    this.departmentId,
    this.departmentName,
  });

  final DateTime month;
  final int newFollowers;
  final int departures;
  final int pendingApprovals;
  final int activeFollowers;
  final String? departmentId;
  final String? departmentName;

  int get netGrowth => newFollowers - departures;

  bool get isGlobal => departmentId == null;

  String get scopeLabel => departmentName ?? 'Global';
}
