import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  static const _backgroundColor = Color(0xFF0F172A);
  static const _accentColor = Color(0xFFDEFF9A);
  static const _secondaryTextColor = Color(0xFF94A3B8);

  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_OnboardingSlideData> _slides = const [
    _OnboardingSlideData(
      title: 'Bienvenido a SHARAT',
      subtitle: 'Servir con excelencia es nuestra misi\u00f3n.',
      body:
          'Una plataforma dise\u00f1ada para que tu organizaci\u00f3n ministre y atienda a cada persona con la dedicaci\u00f3n que merece.',
      showLogo: true,
    ),
    _OnboardingSlideData(
      title: 'Gesti\u00f3n que Conecta',
      subtitle: 'Eficiencia que fortalece tu comunidad.',
      body:
          'Registra visitas, coordina equipos y recibe alertas en tiempo real.',
    ),
    _OnboardingSlideData(
      title: 'Nadie se queda atr\u00e1s',
      subtitle: 'Seguimiento desde el primer d\u00eda.',
      body:
          'Una estructura s\u00f3lida para que cada nuevo miembro se sienta parte de la familia.',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _slides.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final slide = _slides[index];
                    return _OnboardingSlide(
                      data: slide,
                      accentColor: _accentColor,
                      secondaryTextColor: _secondaryTextColor,
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              SmoothPageIndicator(
                controller: _pageController,
                count: _slides.length,
                effect: ExpandingDotsEffect(
                  expansionFactor: 2.8,
                  spacing: 10,
                  radius: 999,
                  dotHeight: 10,
                  dotWidth: 10,
                  dotColor: Colors.white.withValues(alpha: 0.16),
                  activeDotColor: _accentColor,
                ),
              ),
              const SizedBox(height: 28),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: _currentPage == _slides.length - 1
                    ? SizedBox(
                        key: const ValueKey('start-button'),
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () {},
                          style: FilledButton.styleFrom(
                            backgroundColor: _accentColor,
                            foregroundColor: _backgroundColor,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          child: const Text('Empezar Registro'),
                        ),
                      )
                    : const SizedBox(
                        key: ValueKey('button-spacer'),
                        height: 56,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingSlide extends StatelessWidget {
  const _OnboardingSlide({
    required this.data,
    required this.accentColor,
    required this.secondaryTextColor,
  });

  final _OnboardingSlideData data;
  final Color accentColor;
  final Color secondaryTextColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight - 16),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (data.showLogo) ...[
                      Container(
                        width: 150,
                        height: 150,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: accentColor, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: accentColor.withValues(alpha: 0.12),
                              blurRadius: 24,
                              spreadRadius: 4,
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/sharat_logo.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 36),
                    ],
                    Text(
                      data.title,
                      textAlign: TextAlign.center,
                      style: textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      data.subtitle,
                      textAlign: TextAlign.center,
                      style: textTheme.titleMedium?.copyWith(
                        color: accentColor,
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      data.body,
                      textAlign: TextAlign.center,
                      style: textTheme.bodyLarge?.copyWith(
                        color: secondaryTextColor,
                        height: 1.7,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _OnboardingSlideData {
  const _OnboardingSlideData({
    required this.title,
    required this.subtitle,
    required this.body,
    this.showLogo = false,
  });

  final String title;
  final String subtitle;
  final String body;
  final bool showLogo;
}
