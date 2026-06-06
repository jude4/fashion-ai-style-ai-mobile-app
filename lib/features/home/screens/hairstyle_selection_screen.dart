import 'dart:ui';

import 'package:flutter/material.dart';

import 'professional_studio_screen.dart';

class HairstyleSelectionScreen extends StatelessWidget {
  const HairstyleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: _HairstyleBackground()),
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 88),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 360),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            _HairTopBar(),
                            SizedBox(height: 23),
                            _SearchBox(),
                            SizedBox(height: 17),
                            _StyleFilters(),
                            SizedBox(height: 17),
                            _FeaturedHairCard(),
                            SizedBox(height: 12),
                            _StyleOptionRow(),
                            SizedBox(height: 18),
                            _StylePreviewCard(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const _HairBottomNavigation(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HairTopBar extends StatelessWidget {
  const _HairTopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 25,
          height: 25,
          padding: const EdgeInsets.all(1),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFFE9C349).withValues(alpha: 0.22),
            ),
          ),
          child: ClipOval(
            child: Image.asset('assets/img/male-face.png', fit: BoxFit.cover),
          ),
        ),
        const SizedBox(width: 8),
        const Text(
          'StyleAI',
          style: TextStyle(
            fontFamily: 'Playfair Display',
            color: Colors.white,
            fontSize: 13,
            height: 1,
            fontWeight: FontWeight.w600,
          ),
        ),
        const Spacer(),
        Container(
          height: 19,
          padding: const EdgeInsets.symmetric(horizontal: 9),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: const Color(0xFFE9C349).withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: const Color(0xFFE9C349).withValues(alpha: 0.20),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.auto_awesome, color: Color(0xFFE9C349), size: 9),
              SizedBox(width: 5),
              Text(
                '50 Credits',
                style: TextStyle(
                  color: Color(0xFFE9C349),
                  fontSize: 8,
                  height: 1,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SearchBox extends StatelessWidget {
  const _SearchBox();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(2),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          height: 47,
          padding: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.07),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
          ),
          child: Row(
            children: [
              Icon(
                Icons.search,
                size: 16,
                color: Colors.white.withValues(alpha: 0.64),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  'Search hairstyle styles...',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.50),
                    fontSize: 12.5,
                    height: 1,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StyleFilters extends StatelessWidget {
  const _StyleFilters();

  @override
  Widget build(BuildContext context) {
    const filters = ['ALL STYLES', 'BUZZCUT', 'LONG WAVE'];

    return SizedBox(
      height: 24,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 9),
        itemBuilder: (context, index) {
          final active = index == 0;
          return Container(
            height: 24,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: active
                  ? const Color(0xFFE9C349).withValues(alpha: 0.16)
                  : Colors.white.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: active
                    ? const Color(0xFFE9C349)
                    : Colors.white.withValues(alpha: 0.10),
              ),
            ),
            child: Text(
              filters[index],
              style: TextStyle(
                color: active ? const Color(0xFFE9C349) : Colors.white,
                fontSize: 7.8,
                height: 1,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.5,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _FeaturedHairCard extends StatelessWidget {
  const _FeaturedHairCard();

  Future<void> _openProfessionalStudio(BuildContext context) async {
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 520),
        pageBuilder: (_, animation, __) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: const ProfessionalStudioScreen(),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _openProfessionalStudio(context),
          child: Container(
            height: 178,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFFE9C349).withValues(alpha: 0.36),
              ),
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    'assets/img/female-front-view.png',
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.06),
                          Colors.black.withValues(alpha: 0.15),
                          Colors.black.withValues(alpha: 0.86),
                        ],
                        stops: const [0, 0.45, 1],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 17,
                  right: 17,
                  bottom: 15,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'TRENDING NOW',
                        style: TextStyle(
                          color: Color(0xFFE9C349),
                          fontSize: 8.2,
                          height: 1,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.1,
                        ),
                      ),
                      const SizedBox(height: 7),
                      const Text(
                        'The Platinum Sculpt',
                        style: TextStyle(
                          fontFamily: 'Playfair Display',
                          color: Colors.white,
                          fontSize: 22,
                          height: 1,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        height: 27,
                        padding: const EdgeInsets.symmetric(horizontal: 17),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.68),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: const Color(0xFFE9C349)),
                        ),
                        child: const Text(
                          'TRY THIS STYLE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 8,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.5,
                          ),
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

class _StyleOptionRow extends StatelessWidget {
  const _StyleOptionRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(
          child: _StyleOptionCard(
            image: 'assets/img/female-side-view.png',
            label: 'MINIMALIST',
            title: 'Classic Bob',
            active: true,
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: _StyleOptionCard(
            image: 'assets/img/male-face.png',
            label: 'PRECISION',
            title: 'Urban Fade',
            active: false,
          ),
        ),
      ],
    );
  }
}

class _StyleOptionCard extends StatelessWidget {
  const _StyleOptionCard({
    required this.image,
    required this.label,
    required this.title,
    required this.active,
  });

  final String image;
  final String label;
  final String title;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(11),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: const EdgeInsets.fromLTRB(10, 10, 10, 11),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(11),
            border: Border.all(
              color: active
                  ? const Color(0xFFE9C349).withValues(alpha: 0.42)
                  : Colors.white.withValues(alpha: 0.09),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  height: 90,
                  width: double.infinity,
                  child: Image.asset(image, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 11),
              Text(
                label,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.60),
                  fontSize: 7.5,
                  height: 1,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.9,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  height: 1,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StylePreviewCard extends StatelessWidget {
  const _StylePreviewCard();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(18, 17, 18, 18),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Text(
                    'Style Preview',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      height: 1,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Spacer(),
                  Icon(Icons.auto_awesome, color: Color(0xFFE9C349), size: 15),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Drag to compare your transformation',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.58),
                  fontSize: 9,
                  height: 1,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(11),
                child: SizedBox(
                  height: 140,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Image.asset(
                          'assets/img/hero-onboarding-sharp.png',
                          fit: BoxFit.cover,
                          alignment: Alignment.center,
                        ),
                      ),
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.black.withValues(alpha: 0.18),
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.35),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned.fill(
                        child: CustomPaint(painter: _SplitPainter()),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HairBottomNavigation extends StatelessWidget {
  const _HairBottomNavigation();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: 58,
          padding: const EdgeInsets.fromLTRB(24, 7, 24, 10),
          decoration: BoxDecoration(
            color: const Color(0xFF17131B).withValues(alpha: 0.96),
            border: Border(
              top: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              _HairNavItem(icon: Icons.home_outlined, active: false),
              _HairNavItem(icon: Icons.auto_awesome, active: true),
              _HairNavItem(icon: Icons.collections_outlined, active: false),
              _HairNavItem(icon: Icons.settings_outlined, active: false),
            ],
          ),
        ),
      ),
    );
  }
}

class _HairNavItem extends StatelessWidget {
  const _HairNavItem({required this.icon, required this.active});

  final IconData icon;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 29,
      height: 29,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: active
            ? const Color(0xFFE9C349).withValues(alpha: 0.20)
            : Colors.transparent,
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        size: 16,
        color: active
            ? const Color(0xFFE9C349)
            : const Color(0xFFE2E2E2).withValues(alpha: 0.58),
      ),
    );
  }
}

class _HairstyleBackground extends StatelessWidget {
  const _HairstyleBackground();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF080809), Color(0xFF141015), Color(0xFF070707)],
        ),
      ),
      child: CustomPaint(
        painter: _HairstyleBackgroundPainter(),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _HairstyleBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final purple = Paint()
      ..shader =
          RadialGradient(
            colors: [
              const Color(0xFF2E0854).withValues(alpha: 0.18),
              const Color(0xFF2E0854).withValues(alpha: 0),
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width * 0.62, size.height * 0.28),
              radius: size.width * 0.78,
            ),
          );

    final gold = Paint()
      ..shader =
          RadialGradient(
            colors: [
              const Color(0xFFE9C349).withValues(alpha: 0.04),
              const Color(0xFFE9C349).withValues(alpha: 0),
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width * 0.5, size.height * 0.82),
              radius: size.width * 0.58,
            ),
          );

    final vignette = Paint()
      ..shader = RadialGradient(
        colors: [Colors.transparent, const Color(0xEA000000)],
        stops: const [0.52, 1],
      ).createShader(Offset.zero & size);

    canvas.drawRect(Offset.zero & size, purple);
    canvas.drawRect(Offset.zero & size, gold);
    canvas.drawRect(Offset.zero & size, vignette);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SplitPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final x = size.width * 0.5;
    final line = Paint()
      ..color = const Color(0xFFE9C349)
      ..strokeWidth = 2;
    canvas.drawLine(Offset(x, 0), Offset(x, size.height), line);

    final handle = Paint()..color = const Color(0xFFE9C349);
    canvas.drawCircle(Offset(x, size.height * 0.52), 12, handle);

    final icon = Paint()
      ..color = const Color(0xFF241A00)
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(x - 4, size.height * 0.52),
      Offset(x + 4, size.height * 0.52),
      icon,
    );
    canvas.drawLine(
      Offset(x, size.height * 0.52 - 4),
      Offset(x, size.height * 0.52 + 4),
      icon,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
