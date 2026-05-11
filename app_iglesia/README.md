# App Iglesia

Base Flutter con Clean Architecture para una plataforma de gestion organizacional con enfoque eclesial y estilo SaaS reusable para empresas.

## Flujo actual

```text
Onboarding
  -> Registro de Organizacion
  -> Verificacion por Codigo
  -> Dashboard Principal Adaptativo
```

## Estructura principal

```text
lib/
  main.dart
  src/
    app/
      app.dart
      demo/
      home/
      theme/
    core/
      access/
        app_role.dart
        department_unit.dart
        module_key.dart
    features/
      auth/
      attendance/
      dashboard/
      members/
      notifications/
      onboarding/
      organization/
      reports/
      visits/
```

## Roles finales

- `Admin`: control total, configuracion de roles y modulos.
- `Gerente`: reportes mensuales globales y estadisticas de crecimiento.
- `Lider de Departamento`: reportes de su area y gestion de seguidores.
- `Anfitrion`: solo ve el registro de nuevas visitas.
- `Presentador`: vista de bienvenida en tiempo real.

## Lo que ya hace la demo

- Navegacion inicial completa desde onboarding hasta dashboard.
- Menu dinamico: si el admin apaga un rol o modulo, desaparece de la consola.
- Dashboard de reportes filtrado por alcance.
- Base de datos de miembros preparada para departamentos y aprobacion de visitas.

## Backend sugerido

Puedes conectar esta base tanto con Firebase como con Supabase:

- `Firebase Auth` o `Supabase Auth` para invitaciones y acceso.
- `Cloud Firestore` o `Supabase Postgres` para miembros, visitas y reportes.
- `Firebase Cloud Messaging` o `Supabase Realtime` para alertas de bienvenida en tiempo real.
