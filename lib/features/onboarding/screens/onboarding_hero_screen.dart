import 'dart:ui';

import 'package:flutter/material.dart';

import 'virtual_wardrobe_screen.dart';

class OnboardingHeroScreen extends StatefulWidget {
  const OnboardingHeroScreen({super.key});

  @override
  State<OnboardingHeroScreen> createState() => _OnboardingHeroScreenState();
}

class _OnboardingHeroScreenState extends State<OnboardingHeroScreen> {
  late final PageController _pageController;
  int _currentPage = 0;

  static const List<_OnboardingSlideData> _slides = [
    _OnboardingSlideData(
      imagePath: 'assets/img/hero-onboarding-sharp.png',
      title: 'Redefine Your Look',
      description:
          'Experience the future of personal styling.\nUpload. Try. Identify. AI preview tailored to\nyour unique features.',
      chips: ['Instant Render', 'Face Mapping'],
    ),
    _OnboardingSlideData(
      imagePath: 'assets/img/feature-highlight.png',
      title: 'Create With AI Precision',
      description:
          'Preview hairstyles, outfits, headshots, and event looks with a premium AI studio built around your image.',
      chips: ['Style Templates', 'Smart Preview'],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _goNext() async {
    if (_currentPage < _slides.length - 1) {
      await _pageController.nextPage(
        duration: const Duration(milliseconds: 520),
        curve: Curves.easeOutCubic,
      );
      return;
    }

    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 560),
        pageBuilder: (_, animation, __) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: const VirtualWardrobeScreen(),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: _pageController,
        itemCount: _slides.length,
        physics: const PageScrollPhysics(),
        onPageChanged: (index) {
          setState(() => _currentPage = index);
        },
        itemBuilder: (context, index) {
          return _OnboardingSlide(
            slide: _slides[index],
            currentPage: _currentPage,
            pageCount: _slides.length,
            onNext: _goNext,
          );
        },
      ),
    );
  }
}

class _OnboardingSlide extends StatelessWidget {
  const _OnboardingSlide({
    required this.slide,
    required this.currentPage,
    required this.pageCount,
    required this.onNext,
  });

  final _OnboardingSlideData slide;
  final int currentPage;
  final int pageCount;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(child: _HeroImage(imagePath: slide.imagePath)),
        const Positioned.fill(child: IgnorePointer(child: _HeroOverlays())),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              children: [
                const _TopBar(),
                const Spacer(),
                _BottomContent(
                  slide: slide,
                  currentPage: currentPage,
                  pageCount: pageCount,
                  onNext: onNext,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _OnboardingSlideData {
  const _OnboardingSlideData({
    required this.imagePath,
    required this.title,
    required this.description,
    required this.chips,
  });

  final String imagePath;
  final String title;
  final String description;
  final List<String> chips;
}

class _HeroImage extends StatelessWidget {
  const _HeroImage({required this.imagePath});

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Image.asset(
        imagePath,
        fit: BoxFit.cover,
        alignment: Alignment.center,
        filterQuality: FilterQuality.medium,
        isAntiAlias: false,
        gaplessPlayback: true,
      ),
    );
  }
}

class _HeroOverlays extends StatelessWidget {
  const _HeroOverlays();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF030204).withValues(alpha: 0.72),
            const Color(0xFF030204).withValues(alpha: 0.08),
            const Color(0xFF030204).withValues(alpha: 0.28),
            const Color(0xFF030204).withValues(alpha: 0.96),
          ],
          stops: const [0, 0.24, 0.58, 1],
        ),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0.76, -0.12),
            radius: 1.15,
            colors: [
              const Color(0xFF2E0854).withValues(alpha: 0.26),
              Colors.transparent,
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text(
          'StyleAI',
          style: TextStyle(
            fontFamily: 'Playfair Display',
            color: Color(0xFFF1F1F1),
            fontSize: 14,
            height: 1,
            fontWeight: FontWeight.w600,
          ),
        ),
        const Spacer(),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: Container(
              height: 26,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: const Color(0xFFE9C349).withValues(alpha: 0.35),
                ),
              ),
              child: const Text(
                '50 Credits',
                style: TextStyle(
                  color: Color(0xFFE9C349),
                  fontSize: 10,
                  height: 1,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          width: 26,
          height: 26,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withValues(alpha: 0.38)),
            gradient: const LinearGradient(
              colors: [Color(0xFF343434), Color(0xFF111111)],
            ),
          ),
          child: const Icon(Icons.person, size: 14, color: Color(0xFFE2E2E2)),
        ),
      ],
    );
  }
}

class _BottomContent extends StatelessWidget {
  const _BottomContent({
    required this.slide,
    required this.currentPage,
    required this.pageCount,
    required this.onNext,
  });

  final _OnboardingSlideData slide;
  final int currentPage;
  final int pageCount;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          slide.title,
          style: const TextStyle(
            fontFamily: 'Playfair Display',
            color: Color(0xFFFFFFFF),
            fontSize: 23,
            height: 1.08,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 7),
        Text(
          slide.description,
          style: TextStyle(
            color: const Color(0xFFE2E2E2).withValues(alpha: 0.76),
            fontSize: 11,
            height: 1.34,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            for (var index = 0; index < slide.chips.length; index++) ...[
              if (index > 0) const SizedBox(width: 8),
              _FeaturePill(label: slide.chips[index]),
            ],
          ],
        ),
        const SizedBox(height: 20),
        _BeginButton(
          onPressed: onNext,
          trailingLabel: currentPage == pageCount - 1 ? 'Start' : 'Next',
        ),
        const SizedBox(height: 20),
        Center(
          child: _PageIndicator(currentPage: currentPage, pageCount: pageCount),
        ),
      ],
    );
  }
}

class _FeaturePill extends StatelessWidget {
  const _FeaturePill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          height: 26,
          padding: const EdgeInsets.symmetric(horizontal: 9),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.07),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: Colors.white.withValues(alpha: 0.11)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 4,
                height: 4,
                decoration: const BoxDecoration(
                  color: Color(0xFFE9C349),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFFE2E2E2),
                  fontSize: 9.5,
                  height: 1,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BeginButton extends StatelessWidget {
  const _BeginButton({required this.onPressed, required this.trailingLabel});

  final VoidCallback onPressed;
  final String trailingLabel;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 47,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(
            colors: [
              const Color(0xFFE9C349).withValues(alpha: 0.94),
              const Color(0xFFAF8D11).withValues(alpha: 0.88),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFE9C349).withValues(alpha: 0.14),
              blurRadius: 18,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(1.1),
          child: TextButton(
            onPressed: onPressed,
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFE9C349),
              backgroundColor: const Color(0xFF080708).withValues(alpha: 0.94),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(9),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14),
            ),
            child: Row(
              children: [
                const Text(
                  'BEGIN EXPERIENCE',
                  style: TextStyle(
                    color: Color(0xFFE9C349),
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.7,
                  ),
                ),
                const Spacer(),
                Text(
                  trailingLabel,
                  style: const TextStyle(
                    color: Color(0xFFE2E2E2),
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 6),
                const Icon(
                  Icons.arrow_forward,
                  color: Color(0xFFE9C349),
                  size: 14,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PageIndicator extends StatelessWidget {
  const _PageIndicator({required this.currentPage, required this.pageCount});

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
            width: currentPage == index ? 26 : 4,
            height: 4,
            decoration: BoxDecoration(
              color: currentPage == index
                  ? const Color(0xFFE9C349)
                  : Colors.white.withValues(alpha: 0.22),
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          if (index != pageCount - 1) const SizedBox(width: 7),
        ],
      ],
    );
  }
}
