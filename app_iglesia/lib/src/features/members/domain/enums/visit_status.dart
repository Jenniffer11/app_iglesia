enum VisitStatus {
  none,
  newVisit,
  notifiedToPresenter,
  pendingLeaderApproval,
  approvedToDepartment,
  rejected,
}

extension VisitStatusX on VisitStatus {
  String get code {
    switch (this) {
      case VisitStatus.none:
        return 'none';
      case VisitStatus.newVisit:
        return 'new_visit';
      case VisitStatus.notifiedToPresenter:
        return 'notified_to_presenter';
      case VisitStatus.pendingLeaderApproval:
        return 'pending_leader_approval';
      case VisitStatus.approvedToDepartment:
        return 'approved_to_department';
      case VisitStatus.rejected:
        return 'rejected';
    }
  }

  String get label {
    switch (this) {
      case VisitStatus.none:
        return 'Sin flujo de visita';
      case VisitStatus.newVisit:
        return 'Nueva visita';
      case VisitStatus.notifiedToPresenter:
        return 'Notificada al presentador';
      case VisitStatus.pendingLeaderApproval:
        return 'Pendiente de aprobacion';
      case VisitStatus.approvedToDepartment:
        return 'Aprobada al departamento';
      case VisitStatus.rejected:
        return 'Rechazada';
    }
  }
}

VisitStatus? visitStatusFromCode(String code) {
  if (code == 'approved_to_ministry') {
    return VisitStatus.approvedToDepartment;
  }

  for (final status in VisitStatus.values) {
    if (status.code == code) {
      return status;
    }
  }

  return null;
}
