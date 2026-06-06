import 'dart:ui';

import 'package:flutter/material.dart';

class ProfessionalStudioScreen extends StatelessWidget {
  const ProfessionalStudioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: _StudioBackground()),
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 88),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 360),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            _StudioTopBar(),
                            SizedBox(height: 20),
                            Center(
                              child: Text(
                                'Professional Studio',
                                style: TextStyle(
                                  fontFamily: 'Playfair Display',
                                  color: Colors.white,
                                  fontSize: 21,
                                  height: 1.05,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            SizedBox(height: 8),
                            Center(
                              child: Text(
                                'Elevate your professional presence with AI-\ngenerated headshots tailored for high-\nstakes corporate and creative environments.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFFC4C7C8),
                                  fontSize: 9.7,
                                  height: 1.3,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            SizedBox(height: 18),
                            _StudioFilters(),
                            SizedBox(height: 16),
                            _StudioStyleCard(
                              image: 'assets/img/maile-front-view.png',
                              badge: 'AI READY',
                              title: 'Tech Executive',
                              description:
                                  'Sleek turtleneck, precision lighting, technology and executive polish.',
                              cta: 'USE TEMPLATE',
                              active: true,
                            ),
                            SizedBox(height: 14),
                            _StudioStyleCard(
                              image: 'assets/img/male-face.png',
                              title: 'Senior Counsel',
                              description:
                                  'Traditional navy suit, firm confidence and trusted authority.',
                              cta: 'USE TEMPLATE',
                              active: false,
                              suitOverlay: true,
                            ),
                            SizedBox(height: 14),
                            _StudioStyleCard(
                              image: 'assets/img/maile-front-view.png',
                              badge: 'POPULAR',
                              title: 'Creative Director',
                              description:
                                  'Art-world editorial light, confident minimalism, and signature presence.',
                              cta: 'USE TEMPLATE',
                              active: true,
                            ),
                            SizedBox(height: 16),
                            _HowItWorksPanel(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const _StudioBottomNavigation(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StudioTopBar extends StatelessWidget {
  const _StudioTopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_back, size: 16),
          color: const Color(0xFFE2E2E2),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints.tightFor(width: 24, height: 24),
          visualDensity: VisualDensity.compact,
        ),
        const SizedBox(width: 5),
        const Text(
          'StyleAI',
          style: TextStyle(
            fontFamily: 'Playfair Display',
            color: Colors.white,
            fontSize: 12,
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
        const SizedBox(width: 8),
        ClipOval(
          child: Image.asset('assets/img/male-face.png', width: 22, height: 22),
        ),
      ],
    );
  }
}

class _StudioFilters extends StatelessWidget {
  const _StudioFilters();

  @override
  Widget build(BuildContext context) {
    const filters = ['ALL STYLES', 'CORPORATE', 'MEDIA'];
    return SizedBox(
      height: 25,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final active = index == 0;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: active
                  ? const Color(0xFFE9C349).withValues(alpha: 0.15)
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
                fontSize: 7.7,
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

class _StudioStyleCard extends StatelessWidget {
  const _StudioStyleCard({
    required this.image,
    required this.title,
    required this.description,
    required this.cta,
    required this.active,
    this.badge,
    this.suitOverlay = false,
  });

  final String image;
  final String title;
  final String description;
  final String cta;
  final bool active;
  final String? badge;
  final bool suitOverlay;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(13),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: const EdgeInsets.fromLTRB(10, 10, 10, 11),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.09),
            borderRadius: BorderRadius.circular(13),
            border: Border.all(
              color: active
                  ? const Color(0xFFE9C349).withValues(alpha: 0.35)
                  : Colors.white.withValues(alpha: 0.08),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(9),
                child: SizedBox(
                  height: 160,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Image.asset(
                          image,
                          fit: BoxFit.cover,
                          alignment: Alignment.topCenter,
                        ),
                      ),
                      if (suitOverlay)
                        Positioned.fill(
                          child: CustomPaint(painter: _SuitPainter()),
                        ),
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.08),
                                Colors.black.withValues(alpha: 0.16),
                                Colors.black.withValues(alpha: 0.68),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (badge != null)
                        Positioned(
                          left: 10,
                          top: 9,
                          child: Container(
                            height: 17,
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.62),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: const Color(
                                  0xFFE9C349,
                                ).withValues(alpha: 0.42),
                              ),
                            ),
                            child: Text(
                              badge!,
                              style: const TextStyle(
                                color: Color(0xFFE9C349),
                                fontSize: 6.8,
                                height: 1,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.7,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13.5,
                  height: 1,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                description,
                style: TextStyle(
                  color: const Color(0xFFE2E2E2).withValues(alpha: 0.58),
                  fontSize: 8.8,
                  height: 1.25,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 27,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    backgroundColor: active ? Colors.transparent : Colors.white,
                    foregroundColor: active
                        ? const Color(0xFFE9C349)
                        : const Color(0xFF161616),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                      side: BorderSide(
                        color: active
                            ? const Color(0xFFE9C349)
                            : Colors.transparent,
                      ),
                    ),
                  ),
                  child: Text(
                    cta,
                    style: TextStyle(
                      color: active
                          ? const Color(0xFFE9C349)
                          : const Color(0xFF161616),
                      fontSize: 8,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.7,
                    ),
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

class _HowItWorksPanel extends StatelessWidget {
  const _HowItWorksPanel();

  @override
  Widget build(BuildContext context) {
    const steps = [
      _StepData(
        '1',
        'Upload 5-10 reference photos of yourself. Our AI learns your facial geometry and lighting.',
      ),
      _StepData(
        '2',
        'Choose your Professional Persona. We apply executive-grade wardrobe, studio lighting, and pose.',
      ),
      _StepData(
        '3',
        'Receive 20+ high-resolution headshots for LinkedIn, portfolios, and presentation decks.',
      ),
    ];

    return ClipRRect(
      borderRadius: BorderRadius.circular(13),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.09),
            borderRadius: BorderRadius.circular(13),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'How it Works',
                style: TextStyle(
                  fontFamily: 'Playfair Display',
                  color: Colors.white,
                  fontSize: 17,
                  height: 1,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 14),
              for (var index = 0; index < steps.length; index++) ...[
                _StepRow(step: steps[index]),
                if (index < steps.length - 1) const SizedBox(height: 12),
              ],
              const SizedBox(height: 15),
              Row(
                children: const [
                  _BeforeAfterThumb(
                    image: 'assets/img/maile-front-view.png',
                    label: 'BEFORE',
                  ),
                  SizedBox(width: 10),
                  Icon(Icons.arrow_forward, color: Color(0xFFE9C349), size: 15),
                  SizedBox(width: 10),
                  _BeforeAfterThumb(
                    image: 'assets/img/male-face.png',
                    label: 'AFTER',
                    active: true,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepData {
  const _StepData(this.number, this.body);

  final String number;
  final String body;
}

class _StepRow extends StatelessWidget {
  const _StepRow({required this.step});

  final _StepData step;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 18,
          height: 18,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: const Color(0xFFE9C349).withValues(alpha: 0.18),
            shape: BoxShape.circle,
          ),
          child: Text(
            step.number,
            style: const TextStyle(
              color: Color(0xFFE9C349),
              fontSize: 8,
              height: 1,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Text(
            step.body,
            style: TextStyle(
              color: const Color(0xFFE2E2E2).withValues(alpha: 0.62),
              fontSize: 8.6,
              height: 1.28,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}

class _BeforeAfterThumb extends StatelessWidget {
  const _BeforeAfterThumb({
    required this.image,
    required this.label,
    this.active = false,
  });

  final String image;
  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Container(
              height: 66,
              decoration: BoxDecoration(
                border: Border.all(
                  color: active
                      ? const Color(0xFFE9C349)
                      : Colors.white.withValues(alpha: 0.10),
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Image.asset(image, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 7),
          Text(
            label,
            style: TextStyle(
              color: active
                  ? const Color(0xFFE9C349)
                  : Colors.white.withValues(alpha: 0.45),
              fontSize: 7.4,
              height: 1,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.7,
            ),
          ),
        ],
      ),
    );
  }
}

class _StudioBottomNavigation extends StatelessWidget {
  const _StudioBottomNavigation();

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
              _StudioNavItem(icon: Icons.home_outlined, active: false),
              _StudioNavItem(icon: Icons.auto_awesome, active: true),
              _StudioNavItem(icon: Icons.collections_outlined, active: false),
              _StudioNavItem(icon: Icons.settings_outlined, active: false),
            ],
          ),
        ),
      ),
    );
  }
}

class _StudioNavItem extends StatelessWidget {
  const _StudioNavItem({required this.icon, required this.active});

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

class _StudioBackground extends StatelessWidget {
  const _StudioBackground();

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
        painter: _StudioBackgroundPainter(),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _StudioBackgroundPainter extends CustomPainter {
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
              center: Offset(size.width * 0.62, size.height * 0.22),
              radius: size.width * 0.82,
            ),
          );
    final vignette = Paint()
      ..shader = RadialGradient(
        colors: [Colors.transparent, const Color(0xEA000000)],
        stops: const [0.5, 1],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, purple);
    canvas.drawRect(Offset.zero & size, vignette);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SuitPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final suit = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFF1C2B38).withValues(alpha: 0.65),
          const Color(0xFF070A0F).withValues(alpha: 0.90),
        ],
      ).createShader(Offset.zero & size);

    final left = Path()
      ..moveTo(size.width * 0.18, size.height)
      ..lineTo(size.width * 0.42, size.height * 0.46)
      ..lineTo(size.width * 0.5, size.height)
      ..close();
    final right = Path()
      ..moveTo(size.width * 0.82, size.height)
      ..lineTo(size.width * 0.58, size.height * 0.46)
      ..lineTo(size.width * 0.5, size.height)
      ..close();
    canvas.drawPath(left, suit);
    canvas.drawPath(right, suit);

    final shirt = Paint()..color = Colors.white.withValues(alpha: 0.75);
    final shirtPath = Path()
      ..moveTo(size.width * 0.43, size.height * 0.50)
      ..lineTo(size.width * 0.57, size.height * 0.50)
      ..lineTo(size.width * 0.52, size.height)
      ..lineTo(size.width * 0.48, size.height)
      ..close();
    canvas.drawPath(shirtPath, shirt);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
