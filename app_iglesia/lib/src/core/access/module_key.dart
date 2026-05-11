enum ModuleKey {
  executiveOverview,
  reportsDashboard,
  followersHub,
  visitIntake,
  liveWelcome,
  moduleConfiguration,
}

extension ModuleKeyX on ModuleKey {
  String get code {
    switch (this) {
      case ModuleKey.executiveOverview:
        return 'executive_overview';
      case ModuleKey.reportsDashboard:
        return 'reports_dashboard';
      case ModuleKey.followersHub:
        return 'followers_hub';
      case ModuleKey.visitIntake:
        return 'visit_intake';
      case ModuleKey.liveWelcome:
        return 'live_welcome';
      case ModuleKey.moduleConfiguration:
        return 'module_configuration';
    }
  }

  String get label {
    switch (this) {
      case ModuleKey.executiveOverview:
        return 'Resumen Ejecutivo';
      case ModuleKey.reportsDashboard:
        return 'Dashboard de Reportes';
      case ModuleKey.followersHub:
        return 'Seguidores';
      case ModuleKey.visitIntake:
        return 'Nuevas Visitas';
      case ModuleKey.liveWelcome:
        return 'Bienvenida en Vivo';
      case ModuleKey.moduleConfiguration:
        return 'Configuracion';
    }
  }

  String get description {
    switch (this) {
      case ModuleKey.executiveOverview:
        return 'Vista general de modulos activos y actividad reciente.';
      case ModuleKey.reportsDashboard:
        return 'Indicadores mensuales y crecimiento por alcance.';
      case ModuleKey.followersHub:
        return 'Personas asignadas al lider de departamento.';
      case ModuleKey.visitIntake:
        return 'Formulario operativo para registrar visitas nuevas.';
      case ModuleKey.liveWelcome:
        return 'Pantalla de recepcion con alertas en tiempo real.';
      case ModuleKey.moduleConfiguration:
        return 'Activacion dinamica de roles y modulos.';
    }
  }

  int get sortOrder {
    switch (this) {
      case ModuleKey.executiveOverview:
        return 1;
      case ModuleKey.reportsDashboard:
        return 2;
      case ModuleKey.followersHub:
        return 3;
      case ModuleKey.visitIntake:
        return 4;
      case ModuleKey.liveWelcome:
        return 5;
      case ModuleKey.moduleConfiguration:
        return 6;
    }
  }
}

ModuleKey? moduleKeyFromCode(String code) {
  for (final module in ModuleKey.values) {
    if (module.code == code) {
      return module;
    }
  }

  return null;
}
