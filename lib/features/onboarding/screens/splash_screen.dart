import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'onboarding_hero_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..forward();

    _fade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.12, 1, curve: Curves.easeOutCubic),
    );
    _scale = Tween<double>(begin: 0.94, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0, 0.72, curve: Curves.easeOutCubic),
      ),
    );

    unawaited(_openOnboarding());
  }

  Future<void> _openOnboarding() async {
    await Future<void>.delayed(const Duration(milliseconds: 2400));
    if (!mounted) return;

    await Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 650),
        pageBuilder: (_, animation, __) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: const OnboardingHeroScreen(),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0.72, -0.08),
            radius: 1.08,
            colors: [
              Color(0x332E0854),
              Color(0x140F0718),
              Color(0xFF050406),
            ],
            stops: [0, 0.48, 1],
          ),
        ),
        child: Stack(
          children: [
            const Positioned.fill(child: _AtmosphericBackground()),
            SafeArea(
              child: Center(
                child: FadeTransition(
                  opacity: _fade,
                  child: ScaleTransition(
                    scale: _scale,
                    child: const _SplashContent(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SplashContent extends StatelessWidget {
  const _SplashContent();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const _LogoMark(size: 128),
        const SizedBox(height: 10),
        const Text(
          'StyleAI',
          style: TextStyle(
            fontFamily: 'Playfair Display',
            color: Color(0xFFEDEDED),
            fontSize: 17,
            height: 1.2,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          "L'ART DE L'INTELLIGENCE",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFFC4C7C8),
            fontSize: 11,
            height: 1.45,
            fontWeight: FontWeight.w700,
            letterSpacing: 5.8,
          ),
        ),
        const SizedBox(height: 30),
        Container(
          width: 116,
          height: 1,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0x00E9C349),
                Color(0x99E9C349),
                Color(0x00E9C349),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _AtmosphericBackground extends StatelessWidget {
  const _AtmosphericBackground();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _AtmosphericPainter(),
      child: const SizedBox.expand(),
    );
  }
}

class _LogoMark extends StatelessWidget {
  const _LogoMark({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: _LogoMarkPainter(),
      ),
    );
  }
}

class _LogoMarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final diamondSize = size.width * 0.54;
    final diamondRect = Rect.fromCenter(
      center: center,
      width: diamondSize,
      height: diamondSize,
    );

    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFE9C349).withValues(alpha: 0.16),
          const Color(0xFFE9C349).withValues(alpha: 0),
        ],
      ).createShader(
        Rect.fromCircle(center: center, radius: size.width * 0.38),
      );

    canvas.drawCircle(center, size.width * 0.38, glowPaint);

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(math.pi / 4);
    canvas.translate(-center.dx, -center.dy);

    final diamond = RRect.fromRectAndRadius(
      diamondRect,
      Radius.circular(size.width * 0.065),
    );
    canvas.drawRRect(
      diamond,
      Paint()..color = const Color(0x331B1B1B),
    );
    canvas.drawRRect(
      diamond,
      Paint()
        ..color = const Color(0xFFE9C349)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    canvas.restore();

    final gemPaint = Paint()..color = const Color(0xFFE9C349);
    final gemWidth = size.width * 0.31;
    final gemHeight = size.width * 0.24;
    final top = center.dy - gemHeight * 0.42;
    final left = center.dx - gemWidth / 2;
    final right = center.dx + gemWidth / 2;
    final bottom = top + gemHeight;
    final midY = top + gemHeight * 0.38;

    final gem = Path()
      ..moveTo(left + gemWidth * 0.18, top)
      ..lineTo(right - gemWidth * 0.18, top)
      ..lineTo(right, midY)
      ..lineTo(center.dx, bottom)
      ..lineTo(left, midY)
      ..close();
    canvas.drawPath(gem, gemPaint);

    final cutPaint = Paint()
      ..color = const Color(0xFF131313)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(left, midY),
      Offset(right, midY),
      cutPaint,
    );
    canvas.drawLine(
      Offset(center.dx, top),
      Offset(center.dx, bottom),
      cutPaint,
    );
    canvas.drawLine(
      Offset(left + gemWidth * 0.36, top),
      Offset(center.dx - gemWidth * 0.1, midY),
      cutPaint,
    );
    canvas.drawLine(
      Offset(right - gemWidth * 0.36, top),
      Offset(center.dx + gemWidth * 0.1, midY),
      cutPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _AtmosphericPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final purpleGlow = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF2E0854).withValues(alpha: 0.24),
          const Color(0xFF2E0854).withValues(alpha: 0),
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(size.width * 0.78, size.height * 0.44),
          radius: size.width * 0.8,
        ),
      );

    final goldGlow = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFE9C349).withValues(alpha: 0.08),
          const Color(0xFFE9C349).withValues(alpha: 0),
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(size.width * 0.5, size.height * 0.52),
          radius: size.width * 0.48,
        ),
      );

    final vignette = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.transparent,
          const Color(0xDD000000),
        ],
        stops: const [0.55, 1],
      ).createShader(Offset.zero & size);

    canvas.drawCircle(
      Offset(size.width * 0.78, size.height * 0.44),
      size.width * 0.8,
      purpleGlow,
    );
    canvas.drawCircle(
      Offset(size.width * 0.5, size.height * 0.52),
      size.width * 0.48,
      goldGlow,
    );
    canvas.drawRect(Offset.zero & size, vignette);

    final hairline = Paint()
      ..color = const Color(0x10E9C349)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.7;

    final center = Offset(size.width * 0.5, size.height * 0.5);
    for (var i = 0; i < 3; i++) {
      final rect = Rect.fromCenter(
        center: center,
        width: 92 + i * 44,
        height: 92 + i * 44,
      );
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(math.pi / 4);
      canvas.translate(-center.dx, -center.dy);
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(14)),
        hairline,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
