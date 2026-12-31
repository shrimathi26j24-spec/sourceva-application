import 'package:flutter/material.dart';

import 'package:sourceva/utils/app_colors.dart';
import 'package:sourceva/utils/app_constants.dart';
import 'package:sourceva/utils/responsive.dart';
import 'package:sourceva/widgets/app_status_card.dart';
import 'package:sourceva/widgets/responsive_layout.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final spacing = Responsive.cardSpacing(context);
    final screenSize = Responsive.sizeOf(context);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: colorScheme.primary,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(
                Icons.eco_rounded,
                color: colorScheme.onPrimary,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            const Text(AppConstants.appName),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _HeroBanner(screenSize: screenSize),
                SizedBox(height: spacing + 10),
                Text(
                  'Application Overview',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                ResponsiveCardGrid(
                  spacing: spacing,
                  children: const [
                    AppStatusCard(
                      label: 'Application Name',
                      value: AppConstants.appName,
                      subtitle: 'Material Design 3 Android app',
                      icon: Icons.apps_rounded,
                    ),
                    AppStatusCard(
                      label: 'Package Name',
                      value: AppConstants.packageName,
                      subtitle: 'Configured in Android Gradle',
                      icon: Icons.inventory_2_rounded,
                    ),
                    AppStatusCard(
                      label: 'App ID',
                      value: '${AppConstants.appId}',
                      subtitle: 'Project identifier',
                      icon: Icons.tag_rounded,
                    ),
                    AppStatusCard(
                      label: 'Local Storage',
                      value: 'SQLite + Local JSON',
                      subtitle: AppConstants.databaseName,
                      icon: Icons.storage_rounded,
                    ),
                  ],
                ),
                SizedBox(height: spacing + 10),
                Text(
                  'Brand Theme Palette',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        _PaletteSwatch(
                          label: 'Dark Green',
                          hex: '#14532D',
                          color: AppColors.darkGreen,
                          foregroundColor: AppColors.white,
                        ),
                        _PaletteSwatch(
                          label: 'Light Green',
                          hex: '#DCFCE7',
                          color: AppColors.lightGreen,
                          foregroundColor: AppColors.darkGreen,
                        ),
                        _PaletteSwatch(
                          label: 'White Surface',
                          hex: '#FFFFFF',
                          color: AppColors.white,
                          foregroundColor: AppColors.textPrimaryLight,
                          showBorder: true,
                        ),
                      ],
                    ),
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

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({required this.screenSize});

  final ScreenSize screenSize;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isWide = screenSize != ScreenSize.compact;

    return Container(
      padding: EdgeInsets.all(isWide ? 28 : 22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.darkGreen, AppColors.emeraldGreen],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1F14532D),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.lightGreen.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.palette_rounded,
                  size: 16,
                  color: AppColors.lightGreen,
                ),
                const SizedBox(width: 6),
                Text(
                  'Material 3 Theme',
                  style: textTheme.labelMedium?.copyWith(
                    color: AppColors.lightGreen,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Welcome to ${AppConstants.appName}',
            style: (isWide ? textTheme.headlineMedium : textTheme.headlineSmall)
                ?.copyWith(color: AppColors.white),
          ),
          const SizedBox(height: 8),
          Text(
            'Clean dark green, white, and light green design with rounded cards, modern typography, and responsive layouts.',
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.lightGreen.withValues(alpha: 0.92),
            ),
          ),
        ],
      ),
    );
  }
}

class _PaletteSwatch extends StatelessWidget {
  const _PaletteSwatch({
    required this.label,
    required this.hex,
    required this.color,
    required this.foregroundColor,
    this.showBorder = false,
  });

  final String label;
  final String hex;
  final Color color;
  final Color foregroundColor;
  final bool showBorder;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      constraints: const BoxConstraints(minWidth: 140),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
        border: showBorder ? Border.all(color: AppColors.outlineLight) : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: textTheme.labelLarge?.copyWith(color: foregroundColor),
          ),
          const SizedBox(height: 2),
          Text(
            hex,
            style: textTheme.labelSmall?.copyWith(
              color: foregroundColor.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}
