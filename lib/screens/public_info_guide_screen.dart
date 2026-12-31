import 'package:flutter/material.dart';

import 'package:sourceva/data/public_info_guide_data.dart';
import 'package:sourceva/utils/app_colors.dart';
import 'package:sourceva/utils/responsive.dart';
import 'package:sourceva/widgets/responsive_layout.dart';

/// Comprehensive guide explaining public information sources, types,
/// official vs unofficial distinctions, government websites, public service
/// portals, and why public information matters.
class PublicInfoGuideScreen extends StatelessWidget {
  const PublicInfoGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final spacing = Responsive.cardSpacing(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Public Information Guide'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Hero overview banner
                Container(
                  padding: const EdgeInsets.all(22),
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
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.lightGreen.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Reference Guide',
                          style: textTheme.labelSmall?.copyWith(
                            color: AppColors.lightGreen,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'What Are Public Information Sources?',
                        style: textTheme.headlineSmall?.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        PublicInfoGuideData.overviewText,
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.lightGreen.withValues(alpha: 0.92),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: spacing + 10),

                // 1. Types of Public Information Sources
                _SectionHeader(
                  title: 'Types of Sources',
                  subtitle: 'Common formats published for public access',
                  icon: Icons.category_rounded,
                ),
                const SizedBox(height: 12),
                ResponsiveCardGrid(
                  spacing: spacing,
                  children: [
                    for (final item in PublicInfoGuideData.sourceTypes)
                      _GuideInfoCard(item: item),
                  ],
                ),
                SizedBox(height: spacing + 10),

                // 2. Official vs Unofficial Sources
                _SectionHeader(
                  title: 'Official vs. Unofficial Sources',
                  subtitle: 'Know when to trust a source or double-check it',
                  icon: Icons.compare_arrows_rounded,
                ),
                const SizedBox(height: 12),
                ResponsiveCardGrid(
                  spacing: spacing,
                  children: [
                    for (final item in PublicInfoGuideData.sourceComparisons)
                      _ComparisonCard(comparison: item),
                  ],
                ),
                SizedBox(height: spacing + 10),

                // 3. Government Websites
                _SectionHeader(
                  title: 'Government Websites',
                  subtitle: 'How to confirm a website is authentic',
                  icon: Icons.language_rounded,
                ),
                const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (var i = 0;
                            i <
                                PublicInfoGuideData
                                    .governmentWebsiteChecks.length;
                            i++) ...[
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.verified_user_rounded,
                                size: 19,
                                color: colorScheme.primary,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  PublicInfoGuideData
                                      .governmentWebsiteChecks[i],
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (i <
                              PublicInfoGuideData
                                      .governmentWebsiteChecks.length -
                                  1)
                            const SizedBox(height: 10),
                        ],
                      ],
                    ),
                  ),
                ),
                SizedBox(height: spacing + 10),

                // 4. Public Service Portals
                _SectionHeader(
                  title: 'Public Service Portals',
                  subtitle: 'Verified online gateways for citizen services',
                  icon: Icons.public_rounded,
                ),
                const SizedBox(height: 12),
                ResponsiveCardGrid(
                  spacing: spacing,
                  children: [
                    for (final item in PublicInfoGuideData.servicePortalUses)
                      _GuideInfoCard(item: item),
                  ],
                ),
                const SizedBox(height: 12),
                Card(
                  color: colorScheme.primaryContainer.withValues(alpha: 0.55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                    side: BorderSide(
                      color: colorScheme.primary.withValues(alpha: 0.16),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.lock_rounded, color: colorScheme.primary),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Safety reminder: Never share OTPs, passwords, or fees through unverified chat links. Always access service portals directly from official department directories.',
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurface,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: spacing + 10),

                // 5. Importance of Public Information
                _SectionHeader(
                  title: 'Why It Matters',
                  subtitle: 'The everyday importance of reliable public data',
                  icon: Icons.insights_rounded,
                ),
                const SizedBox(height: 12),
                ResponsiveCardGrid(
                  spacing: spacing,
                  children: [
                    for (final item in PublicInfoGuideData.importancePoints)
                      _GuideInfoCard(item: item),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 20, color: colorScheme.onPrimaryContainer),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(subtitle, style: textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}

class _GuideInfoCard extends StatelessWidget {
  const _GuideInfoCard({required this.item});

  final GuideCardItem item;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(
                item.icon,
                size: 21,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(item.description, style: textTheme.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ComparisonCard extends StatelessWidget {
  const _ComparisonCard({required this.comparison});

  final SourceComparison comparison;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final badgeBg = comparison.isOfficial
        ? (isDark ? AppColors.darkContainer : AppColors.lightGreen)
        : AppColors.warning.withValues(alpha: isDark ? 0.25 : 0.14);
    final badgeFg = comparison.isOfficial
        ? (isDark ? AppColors.paleGreen : AppColors.darkGreen)
        : (isDark ? const Color(0xFFFCD34D) : const Color(0xFF92400E));

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: badgeBg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    comparison.isOfficial
                        ? Icons.verified_rounded
                        : Icons.warning_amber_rounded,
                    size: 15,
                    color: badgeFg,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    comparison.label,
                    style: textTheme.labelMedium?.copyWith(
                      color: badgeFg,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              comparison.summary,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 10),
            for (final point in comparison.points)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      comparison.isOfficial
                          ? Icons.check_circle_rounded
                          : Icons.error_outline_rounded,
                      size: 16,
                      color: badgeFg,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(point, style: textTheme.bodySmall),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 6),
            Text(
              'Examples: ${comparison.examples}',
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
