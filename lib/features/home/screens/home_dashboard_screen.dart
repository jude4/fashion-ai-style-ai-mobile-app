import 'dart:ui';

import 'package:flutter/material.dart';

import 'upload_reference_screen.dart';

Future<void> _openUploadReference(BuildContext context) async {
  await Navigator.of(context).push(
    PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 520),
      pageBuilder: (_, animation, __) {
        return FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          ),
          child: const UploadReferenceScreen(),
        );
      },
    ),
  );
}

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: _DashboardBackground()),
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(12, 12, 12, 88),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 360),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _DashboardTopBar(),
                            SizedBox(height: 12),
                            _HeroPromptCard(),
                            SizedBox(height: 19),
                            _SectionHeader(title: 'QUICK ACTIONS'),
                            SizedBox(height: 10),
                            _QuickActionGrid(),
                            SizedBox(height: 21),
                            _SectionHeader(
                              title: 'FEATURED STYLES',
                              action: 'VIEW GALLERY',
                            ),
                            SizedBox(height: 10),
                            _FeaturedStyleRail(),
                            SizedBox(height: 21),
                            _SectionHeader(title: 'COMMUNITY FAVORITES'),
                            SizedBox(height: 10),
                            _CommunityFavorites(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const _BottomNavigation(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardTopBar extends StatelessWidget {
  const _DashboardTopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 26,
          height: 26,
          padding: const EdgeInsets.all(1),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFFE9C349).withValues(alpha: 0.25),
            ),
            gradient: const LinearGradient(
              colors: [Color(0xFF2B2231), Color(0xFF0E0E0F)],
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
            fontSize: 15,
            height: 1,
            fontWeight: FontWeight.w600,
          ),
        ),
        const Spacer(),
        Container(
          height: 20,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: const Color(0xFFE9C349).withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: const Color(0xFFE9C349).withValues(alpha: 0.22),
            ),
          ),
          child: const Text(
            '50 CREDITS',
            style: TextStyle(
              color: Color(0xFFE9C349),
              fontSize: 8,
              height: 1,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.8,
            ),
          ),
        ),
      ],
    );
  }
}

class _HeroPromptCard extends StatelessWidget {
  const _HeroPromptCard();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: 112,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF130D17), Color(0xFF261A32), Color(0xFF08080A)],
            ),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: SizedBox(
                    width: 155,
                    child: Image.asset(
                      'assets/img/feature-highlight.png',
                      fit: BoxFit.cover,
                      alignment: Alignment.centerRight,
                    ),
                  ),
                ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF0A080C),
                        const Color(0xFF0A080C).withValues(alpha: 0.82),
                        const Color(0xFF0A080C).withValues(alpha: 0.12),
                      ],
                      stops: const [0, 0.55, 1],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(17, 13, 18, 13),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Reimagine your\nwardrobe with AI',
                      style: TextStyle(
                        fontFamily: 'Playfair Display',
                        color: Colors.white,
                        fontSize: 17,
                        height: 1.08,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Experience digital couture. Our AI\nengine crafts editorial looks.',
                      style: TextStyle(
                        color: const Color(0xFFE2E2E2).withValues(alpha: 0.72),
                        fontSize: 8.5,
                        height: 1.22,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => _openUploadReference(context),
                      child: Container(
                        width: 88,
                        height: 20,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE9C349),
                          borderRadius: BorderRadius.circular(999),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                0xFFE9C349,
                              ).withValues(alpha: 0.18),
                              blurRadius: 14,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: const Text(
                          'START CREATING',
                          style: TextStyle(
                            color: Color(0xFF241A00),
                            fontSize: 7.2,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.2,
                          ),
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
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.action});

  final String title;
  final String? action;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            color: const Color(0xFFE2E2E2).withValues(alpha: 0.68),
            fontSize: 7.8,
            height: 1,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.8,
          ),
        ),
        const Spacer(),
        if (action != null)
          Text(
            action!,
            style: const TextStyle(
              color: Color(0xFFE9C349),
              fontSize: 7.2,
              height: 1,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.7,
            ),
          ),
      ],
    );
  }
}

class _QuickActionGrid extends StatelessWidget {
  const _QuickActionGrid();

  @override
  Widget build(BuildContext context) {
    const actions = [
      _QuickActionData(
        Icons.auto_awesome,
        'New\nTransformation',
        'Generate\nstyles',
      ),
      _QuickActionData(
        Icons.upload_file_outlined,
        'Upload\nPhoto',
        'Personal\nstudio',
      ),
      _QuickActionData(
        Icons.palette_outlined,
        'Style Mixer',
        'Blend\naesthetics',
      ),
      _QuickActionData(Icons.star_border_rounded, 'AI Curator', 'Daily picks'),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: actions.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 9,
        mainAxisSpacing: 9,
        childAspectRatio: 0.96,
      ),
      itemBuilder: (context, index) => _QuickActionCard(data: actions[index]),
    );
  }
}

class _QuickActionData {
  const _QuickActionData(this.icon, this.title, this.subtitle);

  final IconData icon;
  final String title;
  final String subtitle;

  bool get opensUploadReference => title == 'Upload\nPhoto';
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({required this.data});

  final _QuickActionData data;

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: const EdgeInsets.fromLTRB(13, 12, 12, 11),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(data.icon, color: const Color(0xFFE9C349), size: 18),
          const Spacer(),
          Text(
            data.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              height: 1.08,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            data.subtitle,
            style: TextStyle(
              color: const Color(0xFFE2E2E2).withValues(alpha: 0.54),
              fontSize: 9,
              height: 1.18,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(13),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: data.opensUploadReference
            ? GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _openUploadReference(context),
                child: card,
              )
            : card,
      ),
    );
  }
}

class _FeaturedStyleRail extends StatelessWidget {
  const _FeaturedStyleRail();

  @override
  Widget build(BuildContext context) {
    const styles = [
      _FeaturedStyleData(
        'assets/img/gard-style.png',
        'Avant-Garde',
        'Digital Noir',
        '25 Credits',
      ),
      _FeaturedStyleData(
        'assets/img/v-outfit.png',
        'Mood',
        'Cyber Silk',
        '30 Credits',
      ),
      _FeaturedStyleData(
        'assets/img/female-front-view.png',
        'Portrait',
        'Pearl Wave',
        '20 Credits',
      ),
    ];

    return SizedBox(
      height: 202,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: styles.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) =>
            _FeaturedStyleCard(data: styles[index]),
      ),
    );
  }
}

class _FeaturedStyleData {
  const _FeaturedStyleData(this.image, this.badge, this.title, this.credits);

  final String image;
  final String badge;
  final String title;
  final String credits;
}

class _FeaturedStyleCard extends StatelessWidget {
  const _FeaturedStyleCard({required this.data});

  final _FeaturedStyleData data;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 144,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              height: 154,
              width: 144,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset(data.image, fit: BoxFit.cover),
                  ),
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.62),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 10,
                    bottom: 9,
                    child: Container(
                      height: 17,
                      padding: const EdgeInsets.symmetric(horizontal: 7),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.52),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.10),
                        ),
                      ),
                      child: Text(
                        data.badge,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 6.8,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            data.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 9.5,
              height: 1,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            data.credits,
            style: TextStyle(
              color: const Color(0xFFE2E2E2).withValues(alpha: 0.58),
              fontSize: 8.5,
              height: 1,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _CommunityFavorites extends StatelessWidget {
  const _CommunityFavorites();

  @override
  Widget build(BuildContext context) {
    const items = [
      _FavoriteData(
        'assets/img/feature-highlight.png',
        'Neon Elegance',
        'Used by 2.4k stylists',
      ),
      _FavoriteData(
        'assets/img/v-outfit.png',
        'Metallic Minimalist',
        'Used by 1.8k stylists',
      ),
    ];

    return Column(
      children: [
        for (var index = 0; index < items.length; index++) ...[
          _FavoriteTile(data: items[index]),
          if (index < items.length - 1) const SizedBox(height: 9),
        ],
      ],
    );
  }
}

class _FavoriteData {
  const _FavoriteData(this.image, this.title, this.subtitle);

  final String image;
  final String title;
  final String subtitle;
}

class _FavoriteTile extends StatelessWidget {
  const _FavoriteTile({required this.data});

  final _FavoriteData data;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          height: 54,
          padding: const EdgeInsets.fromLTRB(10, 8, 8, 8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.09),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(7),
                child: Image.asset(
                  data.image,
                  width: 38,
                  height: 38,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      data.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10.5,
                        height: 1,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      data.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: const Color(0xFFE2E2E2).withValues(alpha: 0.55),
                        fontSize: 8.5,
                        height: 1,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: Colors.white.withValues(alpha: 0.46),
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomNavigation extends StatelessWidget {
  const _BottomNavigation();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: 58,
          padding: const EdgeInsets.fromLTRB(24, 7, 24, 10),
          decoration: BoxDecoration(
            color: const Color(0xFF161219).withValues(alpha: 0.94),
            border: Border(
              top: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const _BottomNavItem(icon: Icons.home_rounded, active: true),
              _BottomNavItem(
                icon: Icons.auto_awesome,
                active: false,
                onTap: () => _openUploadReference(context),
              ),
              const _BottomNavItem(
                icon: Icons.collections_outlined,
                active: false,
              ),
              const _BottomNavItem(
                icon: Icons.settings_outlined,
                active: false,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  const _BottomNavItem({required this.icon, required this.active, this.onTap});

  final IconData icon;
  final bool active;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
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
      ),
    );
  }
}

class _DashboardBackground extends StatelessWidget {
  const _DashboardBackground();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF080809), Color(0xFF121013), Color(0xFF070707)],
        ),
      ),
      child: CustomPaint(
        painter: _DashboardBackgroundPainter(),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _DashboardBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final purple = Paint()
      ..shader =
          RadialGradient(
            colors: [
              const Color(0xFF2E0854).withValues(alpha: 0.22),
              const Color(0xFF2E0854).withValues(alpha: 0),
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width * 0.72, size.height * 0.08),
              radius: size.width * 0.68,
            ),
          );

    final gold = Paint()
      ..shader =
          RadialGradient(
            colors: [
              const Color(0xFFE9C349).withValues(alpha: 0.055),
              const Color(0xFFE9C349).withValues(alpha: 0),
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width * 0.1, size.height * 0.88),
              radius: size.width * 0.5,
            ),
          );

    final vignette = Paint()
      ..shader = RadialGradient(
        colors: [Colors.transparent, const Color(0xE8000000)],
        stops: const [0.52, 1],
      ).createShader(Offset.zero & size);

    canvas.drawRect(Offset.zero & size, purple);
    canvas.drawRect(Offset.zero & size, gold);
    canvas.drawRect(Offset.zero & size, vignette);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
