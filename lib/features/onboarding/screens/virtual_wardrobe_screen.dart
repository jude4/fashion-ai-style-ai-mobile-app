import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';

import 'auth_welcome_screen.dart';

class VirtualWardrobeScreen extends StatefulWidget {
  const VirtualWardrobeScreen({super.key});

  @override
  State<VirtualWardrobeScreen> createState() => _VirtualWardrobeScreenState();
}

class _VirtualWardrobeScreenState extends State<VirtualWardrobeScreen> {
  late final PageController _pageController;
  int _currentPage = 0;

  static const List<_WardrobeLook> _looks = [
    _WardrobeLook(
      category: 'EVENING WEAR',
      title: 'Midnight Silk Gown',
      subtitle: 'Tailored AI Fit',
      accent: Color(0xFF182635),
    ),
    _WardrobeLook(
      category: 'RUNWAY EDIT',
      title: 'Pearl Satin Suit',
      subtitle: 'Precision Draping',
      accent: Color(0xFF3A2738),
    ),
    _WardrobeLook(
      category: 'SIGNATURE LOOK',
      title: 'Onyx Studio Coat',
      subtitle: 'Curated Proportion',
      accent: Color(0xFF27352E),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.78);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: _WardrobeBackground()),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final compact = constraints.maxHeight < 620;
                final cardHeight = compact ? 250.0 : 280.0;

                return Padding(
                  padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _WardrobeTopBar(),
                      SizedBox(height: compact ? 34 : 47),
                      const Text(
                        'Your Virtual Wardrobe',
                        style: TextStyle(
                          fontFamily: 'Playfair Display',
                          color: Colors.white,
                          fontSize: 23,
                          height: 1.05,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Curate and visualize your perfect look with\nprecision AI modeling.',
                        style: TextStyle(
                          color: const Color(
                            0xFFE2E2E2,
                          ).withValues(alpha: 0.76),
                          fontSize: 11.5,
                          height: 1.32,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: compact ? 28 : 38),
                      SizedBox(
                        height: cardHeight,
                        child: PageView.builder(
                          controller: _pageController,
                          clipBehavior: Clip.none,
                          itemCount: _looks.length,
                          onPageChanged: (index) {
                            setState(() => _currentPage = index);
                          },
                          itemBuilder: (context, index) {
                            return AnimatedBuilder(
                              animation: _pageController,
                              builder: (context, child) {
                                var distance = 0.0;
                                if (_pageController.hasClients &&
                                    _pageController.position.haveDimensions) {
                                  distance = (_pageController.page! - index)
                                      .abs();
                                } else {
                                  distance = (_currentPage - index)
                                      .abs()
                                      .toDouble();
                                }
                                final scale =
                                    1.0 -
                                    math.min(distance * 0.08, 0.08).toDouble();

                                return Transform.scale(
                                  scale: scale,
                                  child: child,
                                );
                              },
                              child: _LookCard(
                                look: _looks[index],
                                active: index == _currentPage,
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: compact ? 22 : 30),
                      Center(
                        child: _WardrobeIndicator(
                          currentPage: _currentPage,
                          pageCount: _looks.length,
                        ),
                      ),
                      const Spacer(),
                      const _WardrobeToolRow(),
                      const SizedBox(height: 22),
                      const _TryOnButton(),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _WardrobeLook {
  const _WardrobeLook({
    required this.category,
    required this.title,
    required this.subtitle,
    required this.accent,
  });

  final String category;
  final String title;
  final String subtitle;
  final Color accent;
}

class _WardrobeTopBar extends StatelessWidget {
  const _WardrobeTopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text(
          'StyleAI',
          style: TextStyle(
            fontFamily: 'Playfair Display',
            color: Color(0xFFF1F1F1),
            fontSize: 13,
            height: 1,
            fontWeight: FontWeight.w600,
          ),
        ),
        const Spacer(),
        TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(
            minimumSize: const Size(44, 28),
            foregroundColor: const Color(0xFFE2E2E2),
            padding: EdgeInsets.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: const Text(
            'SKIP',
            style: TextStyle(
              color: Color(0xFFE2E2E2),
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
        ),
      ],
    );
  }
}

class _LookCard extends StatelessWidget {
  const _LookCard({required this.look, required this.active});

  final _WardrobeLook look;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: active
                    ? Colors.white.withValues(alpha: 0.20)
                    : const Color(0xFFE9C349).withValues(alpha: 0.42),
              ),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color(0xFF070508).withValues(alpha: 0.96),
                  look.accent.withValues(alpha: 0.48),
                  const Color(0xFF050405).withValues(alpha: 0.98),
                ],
                stops: const [0, 0.56, 1],
              ),
              boxShadow: [
                BoxShadow(
                  color: look.accent.withValues(alpha: active ? 0.34 : 0.16),
                  blurRadius: active ? 30 : 18,
                  offset: const Offset(0, 18),
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _CardAtmospherePainter(accent: look.accent),
                  ),
                ),
                Positioned(
                  left: 20,
                  right: 20,
                  top: 22,
                  bottom: 28,
                  child: CustomPaint(painter: _GownPainter()),
                ),
                Positioned(
                  left: 12,
                  right: 12,
                  bottom: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        height: 22,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.12),
                          ),
                        ),
                        child: Text(
                          look.category,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.9,
                          ),
                        ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        look.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          height: 1,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        look.subtitle,
                        style: TextStyle(
                          color: const Color(
                            0xFFE2E2E2,
                          ).withValues(alpha: 0.74),
                          fontSize: 11,
                          height: 1,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WardrobeIndicator extends StatelessWidget {
  const _WardrobeIndicator({
    required this.currentPage,
    required this.pageCount,
  });

  final int currentPage;
  final int pageCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var index = 0; index < pageCount; index++) ...[
          AnimatedContainer(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            width: currentPage == index ? 25 : 5,
            height: 4,
            decoration: BoxDecoration(
              color: currentPage == index
                  ? const Color(0xFFE2E2E2)
                  : Colors.white.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          if (index < pageCount - 1) const SizedBox(width: 6),
        ],
      ],
    );
  }
}

class _WardrobeToolRow extends StatelessWidget {
  const _WardrobeToolRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        _WardrobeToolChip(icon: Icons.palette_outlined, label: 'COLOR'),
        _WardrobeToolChip(icon: Icons.texture_outlined, label: 'TEXTURE'),
        _WardrobeToolChip(icon: Icons.straighten_outlined, label: 'PROPORTION'),
      ],
    );
  }
}

class _WardrobeToolChip extends StatelessWidget {
  const _WardrobeToolChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          height: 27,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.09),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 11, color: const Color(0xFFE2E2E2)),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFFE2E2E2),
                  fontSize: 8.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.9,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TryOnButton extends StatelessWidget {
  const _TryOnButton();

  Future<void> _openAuth(BuildContext context) async {
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 560),
        pageBuilder: (_, animation, __) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: const AuthWelcomeScreen(),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 42,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9),
          gradient: const LinearGradient(
            colors: [Color(0xFFE9C349), Color(0xFFAF8D11)],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFE9C349).withValues(alpha: 0.13),
              blurRadius: 18,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: TextButton(
            onPressed: () => _openAuth(context),
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFE9C349),
              backgroundColor: const Color(0xFF101010),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'TRY ON SELECTED LOOK',
                  style: TextStyle(
                    color: Color(0xFFE9C349),
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
                SizedBox(width: 12),
                Icon(Icons.arrow_forward, color: Color(0xFFE9C349), size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WardrobeBackground extends StatelessWidget {
  const _WardrobeBackground();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0B0B0C), Color(0xFF171019), Color(0xFF0A0A0B)],
          stops: [0, 0.5, 1],
        ),
      ),
      child: CustomPaint(
        painter: _WardrobeBackgroundPainter(),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _WardrobeBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final purple = Paint()
      ..shader =
          RadialGradient(
            colors: [
              const Color(0xFF2E0854).withValues(alpha: 0.34),
              const Color(0xFF2E0854).withValues(alpha: 0),
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width * 0.42, size.height * 0.48),
              radius: size.width * 0.72,
            ),
          );

    final gold = Paint()
      ..shader =
          RadialGradient(
            colors: [
              const Color(0xFFE9C349).withValues(alpha: 0.08),
              const Color(0xFFE9C349).withValues(alpha: 0),
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width * 0.98, size.height * 0.62),
              radius: size.width * 0.38,
            ),
          );

    final vignette = Paint()
      ..shader = RadialGradient(
        colors: [Colors.transparent, const Color(0xE6000000)],
        stops: const [0.52, 1],
      ).createShader(Offset.zero & size);

    canvas.drawRect(Offset.zero & size, purple);
    canvas.drawRect(Offset.zero & size, gold);
    canvas.drawRect(Offset.zero & size, vignette);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CardAtmospherePainter extends CustomPainter {
  const _CardAtmospherePainter({required this.accent});

  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final glow = Paint()
      ..shader = RadialGradient(
        center: const Alignment(0.3, 0.38),
        radius: 0.78,
        colors: [accent.withValues(alpha: 0.34), Colors.transparent],
      ).createShader(Offset.zero & size);

    canvas.drawRect(Offset.zero & size, glow);

    final floor = Paint()
      ..shader =
          LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              const Color(0xFFE9C349).withValues(alpha: 0.08),
              Colors.transparent,
            ],
          ).createShader(
            Rect.fromLTWH(
              0,
              size.height * 0.62,
              size.width,
              size.height * 0.38,
            ),
          );

    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.52, size.height * 0.77),
        width: size.width * 0.66,
        height: size.height * 0.11,
      ),
      floor,
    );
  }

  @override
  bool shouldRepaint(covariant _CardAtmospherePainter oldDelegate) {
    return oldDelegate.accent != accent;
  }
}

class _GownPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width * 0.5;
    final topY = size.height * 0.08;
    final waistY = size.height * 0.33;
    final hemY = size.height * 0.9;

    final shadow = Paint()
      ..color = const Color(0xCC010204)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 11);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(centerX, hemY),
        width: size.width * 0.76,
        height: size.height * 0.09,
      ),
      shadow,
    );

    final torso = Path()
      ..moveTo(centerX - size.width * 0.16, topY + size.height * 0.08)
      ..cubicTo(
        centerX - size.width * 0.22,
        waistY * 0.72,
        centerX - size.width * 0.16,
        waistY,
        centerX - size.width * 0.07,
        waistY,
      )
      ..lineTo(centerX + size.width * 0.08, waistY)
      ..cubicTo(
        centerX + size.width * 0.18,
        waistY,
        centerX + size.width * 0.22,
        waistY * 0.72,
        centerX + size.width * 0.15,
        topY + size.height * 0.08,
      )
      ..quadraticBezierTo(
        centerX,
        topY + size.height * 0.02,
        centerX - size.width * 0.16,
        topY + size.height * 0.08,
      )
      ..close();

    final skirt = Path()
      ..moveTo(centerX - size.width * 0.08, waistY)
      ..cubicTo(
        centerX - size.width * 0.22,
        waistY + size.height * 0.18,
        centerX - size.width * 0.29,
        hemY - size.height * 0.08,
        centerX - size.width * 0.35,
        hemY,
      )
      ..cubicTo(
        centerX - size.width * 0.08,
        hemY + size.height * 0.05,
        centerX + size.width * 0.31,
        hemY + size.height * 0.03,
        centerX + size.width * 0.4,
        hemY - size.height * 0.02,
      )
      ..cubicTo(
        centerX + size.width * 0.22,
        hemY - size.height * 0.11,
        centerX + size.width * 0.22,
        waistY + size.height * 0.13,
        centerX + size.width * 0.08,
        waistY,
      )
      ..close();

    final fabric = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF121A25), Color(0xFF030509), Color(0xFF1C2232)],
        stops: [0, 0.48, 1],
      ).createShader(Offset.zero & size);

    canvas.drawPath(skirt, fabric);
    canvas.drawPath(torso, fabric);

    final highlight = Paint()
      ..color = const Color(0xFF314052).withValues(alpha: 0.44)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;

    for (final dx in [-0.2, -0.08, 0.08, 0.2]) {
      final path = Path()
        ..moveTo(centerX + size.width * dx * 0.35, waistY + 2)
        ..cubicTo(
          centerX + size.width * dx,
          waistY + size.height * 0.2,
          centerX + size.width * dx * 1.2,
          hemY - size.height * 0.05,
          centerX + size.width * dx * 1.4,
          hemY,
        );
      canvas.drawPath(path, highlight);
    }

    final wrap = Paint()
      ..color = const Color(0xFF26364B).withValues(alpha: 0.72)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(centerX - size.width * 0.13, topY + size.height * 0.1),
      Offset(centerX + size.width * 0.07, waistY),
      wrap,
    );
    canvas.drawLine(
      Offset(centerX + size.width * 0.13, topY + size.height * 0.1),
      Offset(centerX - size.width * 0.04, waistY),
      wrap,
    );

    final neck = Paint()..color = const Color(0xFF111113);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(centerX, topY + size.height * 0.03),
          width: size.width * 0.12,
          height: size.height * 0.08,
        ),
        const Radius.circular(6),
      ),
      neck,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
