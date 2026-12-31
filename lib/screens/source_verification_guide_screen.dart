import 'package:flutter/material.dart';

import 'package:sourceva/data/source_verification_guide_data.dart';
import 'package:sourceva/screens/verification_checklist_screen.dart';
import 'package:sourceva/utils/app_colors.dart';
import 'package:sourceva/utils/responsive.dart';
import 'package:sourceva/widgets/responsive_layout.dart';

/// Guide covering domain checking, publisher identification, publication dates,
/// official references, contact verification, suspicious website red flags,
/// and side-by-side information comparison.
class SourceVerificationGuideScreen extends StatelessWidget {
  const SourceVerificationGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final spacing = Responsive.cardSpacing(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Source Verification Guide'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Hero banner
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
                          'Verification Toolkit',
                          style: textTheme.labelSmall?.copyWith(
                            color: AppColors.lightGreen,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Verify Any Source With Confidence',
                        style: textTheme.headlineSmall?.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        SourceVerificationGuideData.overviewText,
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.lightGreen.withValues(alpha: 0.92),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: spacing + 10),

                // 1. Domain Checking
                const _SectionHeading(
                  title: 'Domain Checking',
                  subtitle: 'Inspect website addresses before clicking or trusting',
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
                            i < SourceVerificationGuideData.domainChecks.length;
                            i++) ...[
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.check_circle_rounded,
                                size: 18,
                                color: colorScheme.primary,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  SourceVerificationGuideData.domainChecks[i],
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (i <
                              SourceVerificationGuideData.domainChecks.length -
                                  1)
                            const SizedBox(height: 10),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ResponsiveCardGrid(
                  spacing: spacing,
                  children: [
                    for (final example
                        in SourceVerificationGuideData.domainExamples)
                      _DomainExampleCard(example: example),
                  ],
                ),
                SizedBox(height: spacing + 10),

                // 2–5. Publisher ID, Publication Dates, Official References, Contact Info
                const _SectionHeading(
                  title: 'Core Verification Checks',
                  subtitle: 'Publisher, dates, official citations, and contacts',
                  icon: Icons.verified_user_rounded,
                ),
                const SizedBox(height: 12),
                ResponsiveCardGrid(
                  spacing: spacing,
                  children: [
                    for (final group in SourceVerificationGuideData.coreChecks)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 42,
                                    height: 42,
                                    decoration: BoxDecoration(
                                      color: colorScheme.primaryContainer,
                                      borderRadius: BorderRadius.circular(13),
                                    ),
                                    child: Icon(
                                      group.icon,
                                      size: 21,
                                      color: colorScheme.onPrimaryContainer,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      group.title,
                                      style: textTheme.titleSmall?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(group.summary, style: textTheme.bodySmall),
                              const SizedBox(height: 10),
                              for (final check in group.checks)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 6),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Icon(
                                        Icons.check_circle_rounded,
                                        size: 15,
                                        color: colorScheme.primary,
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          check,
                                          style: textTheme.bodySmall?.copyWith(
                                            color: colorScheme.onSurface,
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
                  ],
                ),
                SizedBox(height: spacing + 10),

                // 6. Suspicious Websites
                const _SectionHeading(
                  title: 'Suspicious Websites',
                  subtitle: 'Red flags that signal lookalike or scam pages',
                  icon: Icons.warning_amber_rounded,
                ),
                const SizedBox(height: 12),
                Card(
                  color: AppColors.warning.withValues(alpha: isDark ? 0.16 : 0.08),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(
                      color: AppColors.warning.withValues(
                        alpha: isDark ? 0.45 : 0.35,
                      ),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (var i = 0;
                            i <
                                SourceVerificationGuideData
                                    .suspiciousWebsiteSigns.length;
                            i++) ...[
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.report_problem_rounded,
                                size: 18,
                                color: isDark
                                    ? const Color(0xFFFCD34D)
                                    : const Color(0xFF92400E),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  SourceVerificationGuideData
                                      .suspiciousWebsiteSigns[i],
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (i <
                              SourceVerificationGuideData
                                      .suspiciousWebsiteSigns.length -
                                  1)
                            const SizedBox(height: 10),
                        ],
                      ],
                    ),
                  ),
                ),
                SizedBox(height: spacing + 10),

                // 7. Information Comparison
                const _SectionHeading(
                  title: 'Information Comparison',
                  subtitle: 'Compare claims side by side across credible sources',
                  icon: Icons.compare_arrows_rounded,
                ),
                const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        for (var i = 0;
                            i <
                                SourceVerificationGuideData
                                    .comparisonCriteria.length;
                            i++) ...[
                          _ComparisonRow(
                            item: SourceVerificationGuideData
                                .comparisonCriteria[i],
                          ),
                          if (i <
                              SourceVerificationGuideData
                                      .comparisonCriteria.length -
                                  1) ...[
                            const SizedBox(height: 10),
                            const Divider(),
                            const SizedBox(height: 10),
                          ],
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  color: colorScheme.primaryContainer.withValues(alpha: 0.55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(
                      color: colorScheme.primary.withValues(alpha: 0.16),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '4-Step Cross-Check Routine',
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 10),
                        for (var i = 0;
                            i <
                                SourceVerificationGuideData
                                    .comparisonSteps.length;
                            i++) ...[
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 26,
                                height: 26,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: colorScheme.primary,
                                  borderRadius: BorderRadius.circular(9),
                                ),
                                child: Text(
                                  '${i + 1}',
                                  style: textTheme.labelSmall?.copyWith(
                                    color: colorScheme.onPrimary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 3),
                                  child: Text(
                                    SourceVerificationGuideData
                                        .comparisonSteps[i],
                                    style: textTheme.bodySmall?.copyWith(
                                      color: colorScheme.onSurface,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (i <
                              SourceVerificationGuideData
                                      .comparisonSteps.length -
                                  1)
                            const SizedBox(height: 10),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 52,
                  child: FilledButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const VerificationChecklistScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.checklist_rounded),
                    label: const Text('Open Interactive Checklist'),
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

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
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

class _DomainExampleCard extends StatelessWidget {
  const _DomainExampleCard({required this.example});

  final DomainExample example;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final badgeBg = example.isSafe
        ? (isDark ? AppColors.darkContainer : AppColors.lightGreen)
        : AppColors.warning.withValues(alpha: isDark ? 0.25 : 0.14);
    final badgeFg = example.isSafe
        ? (isDark ? AppColors.paleGreen : AppColors.darkGreen)
        : (isDark ? const Color(0xFFFCD34D) : const Color(0xFF92400E));

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
              decoration: BoxDecoration(
                color: badgeBg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    example.isSafe
                        ? Icons.verified_rounded
                        : Icons.warning_amber_rounded,
                    size: 14,
                    color: badgeFg,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    example.verdict,
                    style: textTheme.labelSmall?.copyWith(
                      color: badgeFg,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              example.url,
              style: textTheme.titleSmall?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(example.reason, style: textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _ComparisonRow extends StatelessWidget {
  const _ComparisonRow({required this.item});

  final ComparisonRowItem item;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final warnColor = isDark ? const Color(0xFFFCD34D) : const Color(0xFF92400E);
    final okColor = isDark ? AppColors.paleGreen : AppColors.darkGreen;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.aspect,
          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 6),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.check_circle_rounded, size: 15, color: okColor),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                item.reliableSignal,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.error_outline_rounded, size: 15, color: warnColor),
            const SizedBox(width: 6),
            Expanded(
              child: Text(item.warningSignal, style: textTheme.bodySmall),
            ),
          ],
        ),
      ],
    );
  }
}
