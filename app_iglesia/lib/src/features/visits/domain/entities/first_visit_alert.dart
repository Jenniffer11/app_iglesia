class FirstVisitAlert {
  const FirstVisitAlert({
    required this.id,
    required this.memberId,
    required this.triggeredAt,
    required this.presenterUserIds,
    this.acknowledgedAt,
    this.requiresBlinkingIndicator = true,
    this.enableVibration = true,
  });

  final String id;
  final String memberId;
  final DateTime triggeredAt;
  final List<String> presenterUserIds;
  final DateTime? acknowledgedAt;
  final bool requiresBlinkingIndicator;
  final bool enableVibration;
}
