import 'dart:ui';

import 'package:flutter/material.dart';

import 'hairstyle_selection_screen.dart';

class UploadReferenceScreen extends StatelessWidget {
  const UploadReferenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: _UploadBackground()),
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(14, 10, 14, 88),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 360),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            _UploadTopBar(),
                            SizedBox(height: 22),
                            Text(
                              'Upload Reference',
                              style: TextStyle(
                                fontFamily: 'Playfair Display',
                                color: Colors.white,
                                fontSize: 23,
                                height: 1.05,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 7),
                            Text(
                              'For the most accurate AI style transfer, please\nupload a clear portrait with neutral lighting.',
                              style: TextStyle(
                                color: Color(0xFFC4C7C8),
                                fontSize: 10.2,
                                height: 1.27,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            SizedBox(height: 20),
                            _FaceDetectionCard(),
                            SizedBox(height: 20),
                            _GuidelinesPanel(),
                            SizedBox(height: 22),
                            _ProcessingButton(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const _UploadBottomNavigation(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _UploadTopBar extends StatelessWidget {
  const _UploadTopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_back, size: 17),
          color: const Color(0xFFE2E2E2),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints.tightFor(width: 24, height: 24),
          visualDensity: VisualDensity.compact,
        ),
        const SizedBox(width: 6),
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
          width: 25,
          height: 25,
          padding: const EdgeInsets.all(1),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFFE9C349).withValues(alpha: 0.20),
            ),
          ),
          child: ClipOval(
            child: Image.asset('assets/img/male-face.png', fit: BoxFit.cover),
          ),
        ),
        const SizedBox(width: 8),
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
          child: const Text(
            '50 Credits',
            style: TextStyle(
              color: Color(0xFFE9C349),
              fontSize: 8,
              height: 1,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}

class _FaceDetectionCard extends StatelessWidget {
  const _FaceDetectionCard();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          height: 300,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  'assets/img/female-front-view.png',
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                  color: const Color(0xFFBDBDBD),
                  colorBlendMode: BlendMode.saturation,
                ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.34),
                        Colors.black.withValues(alpha: 0.08),
                        Colors.black.withValues(alpha: 0.72),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned.fill(
                child: CustomPaint(painter: _FaceOverlayPainter()),
              ),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 39,
                      height: 39,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.10),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.18),
                        ),
                      ),
                      child: const Icon(
                        Icons.center_focus_strong,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'FACE DETECTION ACTIVE',
                      style: TextStyle(
                        color: Color(0xFFE9C349),
                        fontSize: 9,
                        height: 1,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.6,
                      ),
                    ),
                    const SizedBox(height: 23),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        _SourceChip(
                          icon: Icons.photo_camera_outlined,
                          label: 'Camera',
                          active: true,
                        ),
                        SizedBox(width: 10),
                        _SourceChip(
                          icon: Icons.photo_library_outlined,
                          label: 'Gallery',
                          active: false,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SourceChip extends StatelessWidget {
  const _SourceChip({
    required this.icon,
    required this.label,
    required this.active,
  });

  final IconData icon;
  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 31,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: active
            ? Colors.black.withValues(alpha: 0.52)
            : Colors.white.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: active
              ? const Color(0xFFE9C349).withValues(alpha: 0.72)
              : Colors.white.withValues(alpha: 0.12),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 12),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 9,
              height: 1,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _GuidelinesPanel extends StatelessWidget {
  const _GuidelinesPanel();

  @override
  Widget build(BuildContext context) {
    const items = [
      _GuidelineData(
        Icons.wb_sunny_outlined,
        'Natural Lighting',
        'Avoid harsh shadows or backlight for\nbest results.',
      ),
      _GuidelineData(
        Icons.face_retouching_natural,
        'Centered Framing',
        'Ensure your face is clearly visible and\ncentered.',
      ),
      _GuidelineData(
        Icons.person_outline,
        'Single Subject',
        'AI works best when only one person\nis in the frame.',
      ),
      _GuidelineData(
        Icons.high_quality_outlined,
        'High Resolution',
        'Minimum 1024x1024px image is\nrecommended.',
      ),
    ];

    return ClipRRect(
      borderRadius: BorderRadius.circular(11),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(22, 20, 22, 19),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(11),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Icon(Icons.info_outline, color: Color(0xFFE9C349), size: 12),
                  SizedBox(width: 7),
                  Text(
                    'Upload Guidelines',
                    style: TextStyle(
                      color: Color(0xFFE9C349),
                      fontSize: 9.5,
                      height: 1,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 17),
              for (var index = 0; index < items.length; index++) ...[
                _GuidelineRow(data: items[index]),
                if (index < items.length - 1) const SizedBox(height: 15),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _GuidelineData {
  const _GuidelineData(this.icon, this.title, this.body);

  final IconData icon;
  final String title;
  final String body;
}

class _GuidelineRow extends StatelessWidget {
  const _GuidelineRow({required this.data});

  final _GuidelineData data;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(data.icon, color: const Color(0xFFE9C349), size: 14),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10.5,
                  height: 1,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                data.body,
                style: TextStyle(
                  color: const Color(0xFFE2E2E2).withValues(alpha: 0.58),
                  fontSize: 9,
                  height: 1.18,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProcessingButton extends StatelessWidget {
  const _ProcessingButton();

  Future<void> _openHairstyles(BuildContext context) async {
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 520),
        pageBuilder: (_, animation, __) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: const HairstyleSelectionScreen(),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: 22,
        child: TextButton(
          onPressed: () => _openHairstyles(context),
          style: TextButton.styleFrom(
            foregroundColor: const Color(0xFFE9C349),
            backgroundColor: const Color(0xFFE9C349).withValues(alpha: 0.23),
            padding: const EdgeInsets.symmetric(horizontal: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(999),
              side: BorderSide(
                color: const Color(0xFFE9C349).withValues(alpha: 0.20),
              ),
            ),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.auto_awesome, size: 9),
              SizedBox(width: 6),
              Text(
                'AI Ready for Processing',
                style: TextStyle(
                  color: Color(0xFFE9C349),
                  fontSize: 8.5,
                  height: 1,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UploadBottomNavigation extends StatelessWidget {
  const _UploadBottomNavigation();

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
              _UploadNavItem(icon: Icons.home_outlined, active: false),
              _UploadNavItem(icon: Icons.auto_awesome, active: true),
              _UploadNavItem(icon: Icons.collections_outlined, active: false),
              _UploadNavItem(icon: Icons.settings_outlined, active: false),
            ],
          ),
        ),
      ),
    );
  }
}

class _UploadNavItem extends StatelessWidget {
  const _UploadNavItem({required this.icon, required this.active});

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

class _UploadBackground extends StatelessWidget {
  const _UploadBackground();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF110D12), Color(0xFF171118), Color(0xFF070707)],
        ),
      ),
      child: CustomPaint(
        painter: _UploadBackgroundPainter(),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _UploadBackgroundPainter extends CustomPainter {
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
              center: Offset(size.width * 0.74, size.height * 0.14),
              radius: size.width * 0.72,
            ),
          );

    final gold = Paint()
      ..shader =
          RadialGradient(
            colors: [
              const Color(0xFFE9C349).withValues(alpha: 0.045),
              const Color(0xFFE9C349).withValues(alpha: 0),
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width * 0.52, size.height * 0.54),
              radius: size.width * 0.54,
            ),
          );

    final vignette = Paint()
      ..shader = RadialGradient(
        colors: [Colors.transparent, const Color(0xE8000000)],
        stops: const [0.48, 1],
      ).createShader(Offset.zero & size);

    canvas.drawRect(Offset.zero & size, purple);
    canvas.drawRect(Offset.zero & size, gold);
    canvas.drawRect(Offset.zero & size, vignette);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FaceOverlayPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gold = Paint()
      ..color = const Color(0xFFE9C349).withValues(alpha: 0.42)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final center = Offset(size.width * 0.5, size.height * 0.45);
    final faceRect = Rect.fromCenter(
      center: center,
      width: size.width * 0.52,
      height: size.height * 0.58,
    );
    canvas.drawOval(faceRect, gold);

    final scan = Paint()
      ..color = const Color(0xFFE9C349).withValues(alpha: 0.22)
      ..strokeWidth = 1;
    canvas.drawLine(
      Offset(size.width * 0.18, center.dy),
      Offset(size.width * 0.82, center.dy),
      scan,
    );

    final dot = Paint()..color = const Color(0xFFE9C349);
    canvas.drawCircle(Offset(size.width * 0.43, size.height * 0.38), 3, dot);
    canvas.drawCircle(Offset(size.width * 0.57, size.height * 0.38), 3, dot);

    final frame = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(size.width * 0.5, size.height * 0.48),
        width: size.width * 0.82,
        height: size.height * 0.74,
      ),
      const Radius.circular(22),
    );
    canvas.drawRRect(frame, gold);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
