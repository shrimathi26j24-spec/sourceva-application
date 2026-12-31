import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:sourceva/screens/main_shell_screen.dart';
import 'package:sourceva/screens/onboarding_screen.dart';
import 'package:sourceva/services/app_storage_service.dart';
import 'package:sourceva/utils/app_colors.dart';
import 'package:sourceva/utils/app_constants.dart';
import 'package:sourceva/utils/responsive.dart';
import 'package:sourceva/widgets/sourceva_logo.dart';

/// Animated brand splash screen that automatically navigates to the home screen.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.duration = AppConstants.splashDuration,
    this.nextScreen,
    this.storageService,
  });

  final Duration duration;
  final Widget? nextScreen;
  final AppStorageService? storageService;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AppStorageService _storageService;
  late final AnimationController _controller;
  late final Animation<double> _logoFade;
  late final Animation<double> _logoScale;
  late final Animation<double> _haloScale;
  late final Animation<double> _haloFade;
  late final Animation<double> _titleFade;
  late final Animation<Offset> _titleSlide;
  late final Animation<double> _taglineFade;
  late final Animation<Offset> _taglineSlide;
  late final Animation<double> _progress;

  Timer? _navigationTimer;
  bool _onboardingCompleted = false;

  @override
  void initState() {
    super.initState();
    _storageService = widget.storageService ?? AppStorageService();
    _checkOnboardingStatus();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _logoFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.35, curve: Curves.easeOut),
    );
    _logoScale = Tween<double>(begin: 0.72, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.45, curve: Curves.easeOutBack),
      ),
    );
    _haloScale = Tween<double>(begin: 0.85, end: 1.38).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.12, 0.78, curve: Curves.easeOutCubic),
      ),
    );
    _haloFade = Tween<double>(begin: 0.35, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.12, 0.78, curve: Curves.easeOut),
      ),
    );
    _titleFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.28, 0.62, curve: Curves.easeOut),
    );
    _titleSlide = Tween<Offset>(
      begin: const Offset(0, 0.32),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.28, 0.64, curve: Curves.easeOutCubic),
      ),
    );
    _taglineFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.45, 0.78, curve: Curves.easeOut),
    );
    _taglineSlide = Tween<Offset>(
      begin: const Offset(0, 0.35),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.45, 0.80, curve: Curves.easeOutCubic),
      ),
    );
    _progress = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.08, 0.96, curve: Curves.easeInOut),
    );

    _controller.forward();
    _navigationTimer = Timer(widget.duration, _navigateToNext);
  }

  Future<void> _checkOnboardingStatus() async {
    final completed = await _storageService.isOnboardingCompleted();
    if (!mounted) {
      return;
    }
    _onboardingCompleted = completed;
  }

  void _navigateToNext() {
    if (!mounted) {
      return;
    }

    final destination = widget.nextScreen ??
        (_onboardingCompleted
            ? const MainShellScreen()
            : const OnboardingScreen());
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder: (_, __, ___) => destination,
        transitionDuration: const Duration(milliseconds: 450),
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
    _navigationTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isCompact = Responsive.isCompact(context);
    final logoSize = isCompact ? 104.0 : 124.0;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF0C331C),
                AppColors.darkGreen,
                AppColors.emeraldGreen,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: [
              // Decorative soft light-green ambient circles
              Positioned(
                top: -90,
                right: -70,
                child: _AmbientCircle(
                  diameter: isCompact ? 240 : 320,
                  color: AppColors.lightGreen.withValues(alpha: 0.08),
                ),
              ),
              Positioned(
                bottom: -110,
                left: -80,
                child: _AmbientCircle(
                  diameter: isCompact ? 260 : 360,
                  color: AppColors.paleGreen.withValues(alpha: 0.07),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 28,
                  ),
                  child: Column(
                    children: [
                      const Spacer(),
                      // Animated logo + pulsing halo
                      SizedBox(
                        width: logoSize * 1.65,
                        height: logoSize * 1.65,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            AnimatedBuilder(
                              animation: _controller,
                              builder: (context, _) {
                                return Opacity(
                                  opacity: _haloFade.value,
                                  child: Transform.scale(
                                    scale: _haloScale.value,
                                    child: Container(
                                      width: logoSize * 1.15,
                                      height: logoSize * 1.15,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: AppColors.lightGreen,
                                          width: 2.5,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                            FadeTransition(
                              opacity: _logoFade,
                              child: ScaleTransition(
                                scale: _logoScale,
                                child: SourcevaLogo(
                                  size: logoSize,
                                  inverted: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      // Animated app name
                      SlideTransition(
                        position: _titleSlide,
                        child: FadeTransition(
                          opacity: _titleFade,
                          child: Text(
                            AppConstants.appName,
                            textAlign: TextAlign.center,
                            style: (isCompact
                                    ? textTheme.displaySmall
                                    : textTheme.displaySmall
                                        ?.copyWith(fontSize: 40))
                                ?.copyWith(
                              color: AppColors.white,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.6,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Animated tagline pill
                      SlideTransition(
                        position: _taglineSlide,
                        child: FadeTransition(
                          opacity: _taglineFade,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.lightGreen.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color:
                                    AppColors.lightGreen.withValues(alpha: 0.25),
                              ),
                            ),
                            child: Text(
                              AppConstants.appTagline,
                              textAlign: TextAlign.center,
                              style: textTheme.titleSmall?.copyWith(
                                color: AppColors.lightGreen,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.4,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),
                      // Subtle animated loading progress indicator
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 180),
                        child: AnimatedBuilder(
                          animation: _progress,
                          builder: (context, _) {
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: _progress.value,
                                minHeight: 4,
                                backgroundColor:
                                    AppColors.white.withValues(alpha: 0.18),
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  AppColors.lightGreen,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 14),
                      FadeTransition(
                        opacity: _taglineFade,
                        child: Text(
                          'App ID: ${AppConstants.appId}',
                          style: textTheme.labelSmall?.copyWith(
                            color: AppColors.lightGreen.withValues(alpha: 0.7),
                          ),
                        ),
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

class _AmbientCircle extends StatelessWidget {
  const _AmbientCircle({
    required this.diameter,
    required this.color,
  });

  final double diameter;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}
