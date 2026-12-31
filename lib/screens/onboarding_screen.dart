import 'package:flutter/material.dart';

import 'package:sourceva/data/onboarding_data.dart';
import 'package:sourceva/models/onboarding_slide.dart';
import 'package:sourceva/screens/main_shell_screen.dart';
import 'package:sourceva/services/app_storage_service.dart';
import 'package:sourceva/utils/app_colors.dart';
import 'package:sourceva/utils/app_constants.dart';
import 'package:sourceva/utils/responsive.dart';
import 'package:sourceva/widgets/onboarding_page_indicator.dart';
import 'package:sourceva/widgets/sourceva_logo.dart';

/// Three-slide onboarding flow introducing Sourceva's core workflow.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    this.nextScreen,
    this.storageService,
  });

  final Widget? nextScreen;
  final AppStorageService? storageService;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  final List<OnboardingSlide> _slides = OnboardingData.slides;
  int _currentIndex = 0;

  bool get _isLastPage => _currentIndex == _slides.length - 1;

  void _onNextPressed() {
    if (_isLastPage) {
      _completeOnboarding();
      return;
    }

    _pageController.nextPage(
      duration: const Duration(milliseconds: 340),
      curve: Curves.easeOutCubic,
    );
  }

  void _completeOnboarding() {
    if (!mounted) {
      return;
    }

    final storage = widget.storageService ?? AppStorageService();
    storage.setOnboardingCompleted(true);

    final destination = widget.nextScreen ?? const MainShellScreen();
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder: (_, __, ___) => destination,
        transitionDuration: const Duration(milliseconds: 380),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: child,
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isCompact = Responsive.isCompact(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Column(
              children: [
                // Top brand bar + Skip action
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isCompact ? 16 : 28,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      const SourcevaLogo(size: 32),
                      const SizedBox(width: 10),
                      Text(
                        AppConstants.appName,
                        style: textTheme.titleMedium?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      IgnorePointer(
                        ignoring: _isLastPage,
                        child: AnimatedOpacity(
                          opacity: _isLastPage ? 0 : 1,
                          duration: const Duration(milliseconds: 220),
                          child: TextButton(
                            onPressed: _completeOnboarding,
                            child: const Text('Skip'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Swipeable slide content
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: _slides.length,
                    physics: const BouncingScrollPhysics(),
                    onPageChanged: (index) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return _OnboardingSlideView(
                        slide: _slides[index],
                        slideNumber: index + 1,
                        totalSlides: _slides.length,
                        isCompact: isCompact,
                      );
                    },
                  ),
                ),
                // Page indicators + Next / Get Started action
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    isCompact ? 20 : 32,
                    12,
                    isCompact ? 20 : 32,
                    isCompact ? 24 : 32,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      OnboardingPageIndicator(
                        count: _slides.length,
                        currentIndex: _currentIndex,
                      ),
                      const SizedBox(height: 22),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: FilledButton.icon(
                          onPressed: _onNextPressed,
                          icon: Icon(
                            _isLastPage
                                ? Icons.check_rounded
                                : Icons.arrow_forward_rounded,
                            size: 20,
                          ),
                          iconAlignment: IconAlignment.end,
                          label: Text(
                            _isLastPage ? 'Get Started' : 'Next',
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

class _OnboardingSlideView extends StatelessWidget {
  const _OnboardingSlideView({
    required this.slide,
    required this.slideNumber,
    required this.totalSlides,
    required this.isCompact,
  });

  final OnboardingSlide slide;
  final int slideNumber;
  final int totalSlides;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: isCompact ? 20 : 32,
        vertical: 12,
      ),
      child: Column(
        children: [
          _SlideIllustration(
            slide: slide,
            isCompact: isCompact,
          ),
          const SizedBox(height: 28),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'Step $slideNumber of $totalSlides  •  ${slide.badgeLabel}',
              style: textTheme.labelMedium?.copyWith(
                color: colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            slide.title,
            textAlign: TextAlign.center,
            style: (isCompact
                    ? textTheme.headlineSmall
                    : textTheme.headlineMedium)
                ?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Text(
              slide.description,
              textAlign: TextAlign.center,
              style: textTheme.bodyLarge?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(height: 22),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final point in slide.highlights)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: colorScheme.outlineVariant),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.check_circle_rounded,
                        size: 15,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        point,
                        style: textTheme.labelMedium?.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SlideIllustration extends StatelessWidget {
  const _SlideIllustration({
    required this.slide,
    required this.isCompact,
  });

  final OnboardingSlide slide;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final cardHeight = isCompact ? 220.0 : 250.0;
    final primaryIconSize = isCompact ? 76.0 : 88.0;

    return Container(
      width: double.infinity,
      height: cardHeight,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.darkGreen, AppColors.emeraldGreen],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1F14532D),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: -36,
            right: -30,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.lightGreen.withValues(alpha: 0.12),
              ),
            ),
          ),
          Positioned(
            bottom: -44,
            left: -26,
            child: Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.paleGreen.withValues(alpha: 0.10),
              ),
            ),
          ),
          // Soft ring + main badge + anchored accent badge
          SizedBox(
            width: primaryIconSize + 54,
            height: primaryIconSize + 54,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: primaryIconSize + 54,
                  height: primaryIconSize + 54,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.lightGreen.withValues(alpha: 0.14),
                  ),
                ),
                Container(
                  width: primaryIconSize + 24,
                  height: primaryIconSize + 24,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x280F2418),
                        blurRadius: 16,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Icon(
                    slide.icon,
                    size: primaryIconSize * 0.72,
                    color: AppColors.darkGreen,
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 2,
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.lightGreen,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: AppColors.darkGreen.withValues(alpha: 0.15),
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x220F2418),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      slide.accentIcon,
                      size: 22,
                      color: AppColors.darkGreen,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
