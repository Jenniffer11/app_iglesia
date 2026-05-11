enum MemberStatus { visitor, pendingApproval, active, inactive, removed }

extension MemberStatusX on MemberStatus {
  String get code {
    switch (this) {
      case MemberStatus.visitor:
        return 'visitor';
      case MemberStatus.pendingApproval:
        return 'pending_approval';
      case MemberStatus.active:
        return 'active';
      case MemberStatus.inactive:
        return 'inactive';
      case MemberStatus.removed:
        return 'removed';
    }
  }

  String get label {
    switch (this) {
      case MemberStatus.visitor:
        return 'Visita';
      case MemberStatus.pendingApproval:
        return 'Pendiente de aprobacion';
      case MemberStatus.active:
        return 'Activo';
      case MemberStatus.inactive:
        return 'Inactivo';
      case MemberStatus.removed:
        return 'Baja';
    }
  }
}

MemberStatus? memberStatusFromCode(String code) {
  for (final status in MemberStatus.values) {
    if (status.code == code) {
      return status;
    }
  }

  return null;
}
