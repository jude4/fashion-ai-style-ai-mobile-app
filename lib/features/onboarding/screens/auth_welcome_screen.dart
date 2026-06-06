import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';

import '../../home/screens/home_dashboard_screen.dart';

class AuthWelcomeScreen extends StatelessWidget {
  const AuthWelcomeScreen({super.key});

  static Future<void> openDashboard(BuildContext context) async {
    await Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 560),
        pageBuilder: (_, animation, __) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: const HomeDashboardScreen(),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          const Positioned.fill(child: _AuthBackground()),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final compact = constraints.maxHeight < 620;

                return Padding(
                  padding: EdgeInsets.fromLTRB(
                    20,
                    compact ? 20 : 26,
                    20,
                    compact ? 16 : 22,
                  ),
                  child: Column(
                    children: [
                      _AuthBrand(compact: compact),
                      SizedBox(height: compact ? 20 : 28),
                      _SignInPanel(compact: compact),
                      const Spacer(),
                      const _SecurityFooter(),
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

class _AuthBrand extends StatelessWidget {
  const _AuthBrand({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'StyleAI',
          style: TextStyle(
            fontFamily: 'Playfair Display',
            color: Colors.white,
            fontSize: 34,
            height: 0.98,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: compact ? 8 : 10),
        Text(
          'ELEVATE YOUR AESTHETIC',
          style: TextStyle(
            color: const Color(0xFFE2E2E2).withValues(alpha: 0.72),
            fontSize: 10.5,
            height: 1,
            fontWeight: FontWeight.w800,
            letterSpacing: 3,
          ),
        ),
      ],
    );
  }
}

class _SignInPanel extends StatelessWidget {
  const _SignInPanel({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
        child: Container(
          width: double.infinity,
          constraints: const BoxConstraints(maxWidth: 420),
          padding: EdgeInsets.fromLTRB(
            26,
            compact ? 23 : 28,
            26,
            compact ? 21 : 26,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withValues(alpha: 0.10),
                const Color(0xFF2A2032).withValues(alpha: 0.62),
                const Color(0xFF17140F).withValues(alpha: 0.86),
              ],
              stops: const [0, 0.48, 1],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.42),
                blurRadius: 34,
                offset: const Offset(0, 20),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Welcome Back',
                style: TextStyle(
                  fontFamily: 'Playfair Display',
                  color: Colors.white,
                  fontSize: 22,
                  height: 1.05,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Sign in to your premium fashion suite',
                style: TextStyle(
                  color: const Color(0xFFE2E2E2).withValues(alpha: 0.72),
                  fontSize: 11.5,
                  height: 1,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: compact ? 22 : 28),
              const _SocialButton(
                label: 'Continue with Apple',
                foreground: Color(0xFF151515),
                background: Colors.white,
                icon: _AppleMark(),
                opensDashboard: true,
              ),
              const SizedBox(height: 14),
              _SocialButton(
                label: 'Continue with Google',
                foreground: Colors.white,
                background: Colors.white.withValues(alpha: 0.08),
                borderColor: Colors.white.withValues(alpha: 0.12),
                icon: const _GoogleMark(),
                opensDashboard: true,
              ),
              SizedBox(height: compact ? 16 : 20),
              const _DividerLabel(),
              SizedBox(height: compact ? 18 : 24),
              const _EmailField(),
              SizedBox(height: compact ? 18 : 24),
              const _EmailButton(),
              SizedBox(height: compact ? 24 : 32),
              const _WaitlistPrompt(),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.label,
    required this.foreground,
    required this.background,
    required this.icon,
    required this.opensDashboard,
    this.borderColor,
  });

  final String label;
  final Color foreground;
  final Color background;
  final Widget icon;
  final bool opensDashboard;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 43,
      child: TextButton(
        onPressed: opensDashboard
            ? () => AuthWelcomeScreen.openDashboard(context)
            : () {},
        style: TextButton.styleFrom(
          foregroundColor: foreground,
          backgroundColor: background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
            side: BorderSide(color: borderColor ?? Colors.transparent),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 18),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(width: 18, height: 18, child: Center(child: icon)),
            const SizedBox(width: 10),
            Text(
              label,
              style: TextStyle(
                color: foreground,
                fontSize: 13,
                height: 1,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppleMark extends StatelessWidget {
  const _AppleMark();

  @override
  Widget build(BuildContext context) {
    return const Text(
      'iOS',
      style: TextStyle(
        color: Colors.black,
        fontSize: 9,
        height: 1,
        fontWeight: FontWeight.w900,
        letterSpacing: -0.2,
      ),
    );
  }
}

class _GoogleMark extends StatelessWidget {
  const _GoogleMark();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(3),
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF4285F4),
              Color(0xFF34A853),
              Color(0xFFFBBC05),
              Color(0xFFEA4335),
            ],
          ),
        ),
        child: const SizedBox(width: 13, height: 13),
      ),
    );
  }
}

class _DividerLabel extends StatelessWidget {
  const _DividerLabel();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            color: Colors.white.withValues(alpha: 0.09),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'OR',
            style: TextStyle(
              color: const Color(0xFFE2E2E2).withValues(alpha: 0.36),
              fontSize: 8,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            color: Colors.white.withValues(alpha: 0.09),
          ),
        ),
      ],
    );
  }
}

class _EmailField extends StatelessWidget {
  const _EmailField();

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: TextInputType.emailAddress,
      cursorColor: const Color(0xFFE9C349),
      style: const TextStyle(
        color: Color(0xFFE2E2E2),
        fontSize: 13,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        isDense: true,
        contentPadding: const EdgeInsets.only(bottom: 12),
        hintText: 'Email Address',
        hintStyle: TextStyle(
          color: const Color(0xFFE2E2E2).withValues(alpha: 0.33),
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.20)),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFE9C349)),
        ),
      ),
    );
  }
}

class _EmailButton extends StatelessWidget {
  const _EmailButton();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 43,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          gradient: const LinearGradient(
            colors: [Color(0xFFE9C349), Color(0xFFAF8D11)],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFE9C349).withValues(alpha: 0.10),
              blurRadius: 18,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: TextButton(
            onPressed: () => AuthWelcomeScreen.openDashboard(context),
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFE9C349),
              backgroundColor: const Color(0xFF211D17).withValues(alpha: 0.94),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            child: const Text(
              'Continue with Email',
              style: TextStyle(
                color: Color(0xFFE9C349),
                fontSize: 13,
                height: 1,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WaitlistPrompt extends StatelessWidget {
  const _WaitlistPrompt();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 5,
      runSpacing: 4,
      children: [
        Text(
          "Don't have an account?",
          style: TextStyle(
            color: const Color(0xFFE2E2E2).withValues(alpha: 0.78),
            fontSize: 11,
            height: 1,
            fontWeight: FontWeight.w400,
          ),
        ),
        TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(
            minimumSize: Size.zero,
            padding: EdgeInsets.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            foregroundColor: Colors.white,
          ),
          child: const Text(
            'Join the waitlist',
            style: TextStyle(
              color: Colors.white,
              fontSize: 11,
              height: 1,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}

class _SecurityFooter extends StatelessWidget {
  const _SecurityFooter();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shield_outlined,
              size: 12,
              color: const Color(0xFFE2E2E2).withValues(alpha: 0.54),
            ),
            const SizedBox(width: 7),
            Text(
              'End-to-End Encrypted Secure Access',
              style: TextStyle(
                color: const Color(0xFFE2E2E2).withValues(alpha: 0.48),
                fontSize: 8.5,
                height: 1,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _FooterLink(label: 'Privacy Policy', onPressed: () {}),
            const SizedBox(width: 25),
            _FooterLink(label: 'Terms of Service', onPressed: () {}),
          ],
        ),
      ],
    );
  }
}

class _FooterLink extends StatelessWidget {
  const _FooterLink({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        minimumSize: Size.zero,
        padding: EdgeInsets.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        foregroundColor: const Color(0xFFE2E2E2).withValues(alpha: 0.42),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: const Color(0xFFE2E2E2).withValues(alpha: 0.42),
          fontSize: 8,
          height: 1,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _AuthBackground extends StatelessWidget {
  const _AuthBackground();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF170E20), Color(0xFF241A2D), Color(0xFF070705)],
          stops: [0, 0.44, 1],
        ),
      ),
      child: CustomPaint(
        painter: _AuthBackgroundPainter(),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _AuthBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final purple = Paint()
      ..shader =
          RadialGradient(
            colors: [
              const Color(0xFF8247B9).withValues(alpha: 0.24),
              const Color(0xFF2E0854).withValues(alpha: 0),
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width * 0.18, size.height * 0.12),
              radius: size.width * 0.86,
            ),
          );

    final lowerGold = Paint()
      ..shader =
          RadialGradient(
            colors: [
              const Color(0xFFE9C349).withValues(alpha: 0.07),
              const Color(0xFFE9C349).withValues(alpha: 0),
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width * 0.5, size.height * 0.92),
              radius: size.width * 0.7,
            ),
          );

    canvas.drawRect(Offset.zero & size, purple);
    canvas.drawRect(Offset.zero & size, lowerGold);

    final ribbonPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.035)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 18
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18);

    for (var i = 0; i < 4; i++) {
      final path = Path()
        ..moveTo(size.width * (-0.08 + i * 0.24), 0)
        ..cubicTo(
          size.width * (0.08 + i * 0.2),
          size.height * 0.18,
          size.width * (0.02 + i * 0.16),
          size.height * 0.45,
          size.width * (0.28 + i * 0.22),
          size.height,
        );
      canvas.drawPath(path, ribbonPaint);
    }

    final vignette = Paint()
      ..shader = RadialGradient(
        colors: [Colors.transparent, const Color(0xE9000000)],
        stops: const [0.5, 1],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, vignette);

    final sideTab = Paint()
      ..color = Colors.white.withValues(alpha: 0.035)
      ..style = PaintingStyle.fill;
    final border = Paint()
      ..color = Colors.white.withValues(alpha: 0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final tabRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(-18, size.height * 0.62, 38, 56),
      const Radius.circular(8),
    );
    canvas.drawRRect(tabRect, sideTab);
    canvas.drawRRect(tabRect, border);

    final bottomLine = Paint()
      ..shader =
          LinearGradient(
            colors: [
              Colors.transparent,
              const Color(0xFFE9C349).withValues(alpha: 0.20),
              Colors.transparent,
            ],
          ).createShader(
            Rect.fromLTWH(
              size.width * 0.18,
              size.height * 0.88,
              size.width * 0.64,
              1,
            ),
          )
      ..strokeWidth = 1;
    canvas.drawLine(
      Offset(size.width * 0.18, size.height * 0.88),
      Offset(size.width * 0.82, size.height * 0.88),
      bottomLine,
    );

    final sweep = Paint()
      ..shader = SweepGradient(
        startAngle: 0,
        endAngle: math.pi * 2,
        colors: [
          Colors.white.withValues(alpha: 0),
          Colors.white.withValues(alpha: 0.035),
          Colors.white.withValues(alpha: 0),
        ],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, sweep);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
