import 'package:flutter/material.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({required this.onContinue, super.key});

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1180),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 900;

                  return isWide
                      ? Row(
                          children: [
                            Expanded(child: _HeroPanel(onContinue: onContinue)),
                            const SizedBox(width: 24),
                            const Expanded(child: _FeatureColumn()),
                          ],
                        )
                      : ListView(
                          children: [
                            _HeroPanel(onContinue: onContinue),
                            const SizedBox(height: 20),
                            const _FeatureColumn(),
                          ],
                        );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroPanel extends StatelessWidget {
  const _HeroPanel({required this.onContinue});

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0F172A), Color(0xFF1D4ED8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(36),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Chip(label: Text('Onboarding inicial')),
          const SizedBox(height: 24),
          Text(
            'Una consola profesional para iglesias y empresas.',
            style: theme.textTheme.displaySmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Roles dinamicos, reportes filtrados por alcance y una navegacion pensada para operar sin ruido.',
            style: theme.textTheme.titleMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.86),
              height: 1.45,
            ),
          ),
          const SizedBox(height: 28),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: const [
              _StatChip(label: 'Iglesias'),
              _StatChip(label: 'Empresas'),
              _StatChip(label: 'Tiempo real'),
            ],
          ),
          const SizedBox(height: 40),
          SizedBox(
            width: 260,
            child: FilledButton(
              onPressed: onContinue,
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF0F172A),
              ),
              child: const Text('Comenzar configuracion'),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureColumn extends StatelessWidget {
  const _FeatureColumn();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        _FeatureCard(
          title: 'Jerarquia dinamica',
          description:
              'Admin, Gerente, Lider de Departamento, Anfitrion y Presentador con modulos activables por el admin.',
        ),
        SizedBox(height: 16),
        _FeatureCard(
          title: 'Reportes por alcance',
          description:
              'El Gerente ve estadisticas globales, mientras el Lider solo ve su area y sus seguidores.',
        ),
        SizedBox(height: 16),
        _FeatureCard(
          title: 'Experiencia SaaS',
          description:
              'Onboarding claro, registro guiado de organizacion y panel principal adaptable segun roles activos.',
        ),
      ],
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({required this.title, required this.description});

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(description),
          ],
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white24),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
