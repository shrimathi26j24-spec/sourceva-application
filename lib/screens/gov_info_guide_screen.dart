import 'package:flutter/material.dart';

import 'package:sourceva/data/gov_info_guide_data.dart';
import 'package:sourceva/utils/app_colors.dart';
import 'package:sourceva/utils/responsive.dart';
import 'package:sourceva/widgets/responsive_layout.dart';

/// Structured guide explaining government departments, public services,
/// application procedures, eligibility, required documents, and status checks.
class GovInfoGuideScreen extends StatelessWidget {
  const GovInfoGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final spacing = Responsive.cardSpacing(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Government Information Guide'),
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
                          'Civic Guide',
                          style: textTheme.labelSmall?.copyWith(
                            color: AppColors.lightGreen,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Navigating Government Services',
                        style: textTheme.headlineSmall?.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        GovInfoGuideData.overviewText,
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.lightGreen.withValues(alpha: 0.92),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: spacing + 10),

                // 1. Government Departments
                const _SectionHeading(
                  title: 'Government Departments',
                  subtitle: 'Who handles common citizen records and approvals',
                  icon: Icons.account_balance_rounded,
                ),
                const SizedBox(height: 12),
                ResponsiveCardGrid(
                  spacing: spacing,
                  children: [
                    for (final dept in GovInfoGuideData.departments)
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
                                      dept.icon,
                                      size: 21,
                                      color: colorScheme.onPrimaryContainer,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      dept.name,
                                      style: textTheme.titleSmall?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(
                                dept.responsibility,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurface,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                dept.example,
                                style: textTheme.labelSmall?.copyWith(
                                  color: colorScheme.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
                SizedBox(height: spacing + 10),

                // 2. Public Services
                const _SectionHeading(
                  title: 'Public Services',
                  subtitle: 'Everyday services offered through civic portals',
                  icon: Icons.support_agent_rounded,
                ),
                const SizedBox(height: 12),
                ResponsiveCardGrid(
                  spacing: spacing,
                  children: [
                    for (final service in GovInfoGuideData.publicServices)
                      Card(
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
                                  service.icon,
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
                                      service.title,
                                      style: textTheme.titleSmall?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      service.description,
                                      style: textTheme.bodySmall,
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

                // 3. Application Procedures
                const _SectionHeading(
                  title: 'Application Procedures',
                  subtitle: 'Typical 5-step process for official requests',
                  icon: Icons.format_list_numbered_rounded,
                ),
                const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      children: [
                        for (var i = 0;
                            i < GovInfoGuideData.procedureSteps.length;
                            i++) ...[
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 30,
                                height: 30,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: colorScheme.primary,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  '${i + 1}',
                                  style: textTheme.labelMedium?.copyWith(
                                    color: colorScheme.onPrimary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      GovInfoGuideData.procedureSteps[i].title,
                                      style: textTheme.titleSmall?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      GovInfoGuideData.procedureSteps[i].detail,
                                      style: textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          if (i < GovInfoGuideData.procedureSteps.length - 1)
                            const SizedBox(height: 14),
                        ],
                      ],
                    ),
                  ),
                ),
                SizedBox(height: spacing + 10),

                // 4. Eligibility Criteria
                const _SectionHeading(
                  title: 'Eligibility Criteria',
                  subtitle: 'Common rules checked before approval',
                  icon: Icons.rule_rounded,
                ),
                const SizedBox(height: 12),
                ResponsiveCardGrid(
                  spacing: spacing,
                  children: [
                    for (final item in GovInfoGuideData.eligibilityExamples)
                      Card(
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
                                    Text(
                                      item.description,
                                      style: textTheme.bodySmall,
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

                // 5. Required Documents
                const _SectionHeading(
                  title: 'Required Documents',
                  subtitle: 'Standard document groups with common examples',
                  icon: Icons.folder_copy_rounded,
                ),
                const SizedBox(height: 12),
                ResponsiveCardGrid(
                  spacing: spacing,
                  children: [
                    for (final group in GovInfoGuideData.documentGroups)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    group.icon,
                                    size: 20,
                                    color: colorScheme.primary,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      group.category,
                                      style: textTheme.titleSmall?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              for (final doc in group.examples)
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
                                          doc,
                                          style: textTheme.bodySmall,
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

                // 6. Application Status Tracking
                const _SectionHeading(
                  title: 'Application Status',
                  subtitle: 'What common tracking updates mean',
                  icon: Icons.track_changes_rounded,
                ),
                const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        for (var i = 0;
                            i < GovInfoGuideData.statusStages.length;
                            i++) ...[
                          _StatusRow(stage: GovInfoGuideData.statusStages[i]),
                          if (i < GovInfoGuideData.statusStages.length - 1) ...[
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
                        Icon(Icons.info_rounded, color: colorScheme.primary),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Tracking tip: Use your official Application Reference Number (ARN) only on the department\'s verified portal. Exact fees, document lists, and processing times vary by authority.',
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurface,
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

class _StatusRow extends StatelessWidget {
  const _StatusRow({required this.stage});

  final GovStatusStage stage;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final badgeBg = stage.isWarning
        ? AppColors.warning.withValues(alpha: isDark ? 0.25 : 0.14)
        : (isDark ? AppColors.darkContainer : AppColors.lightGreen);
    final badgeFg = stage.isWarning
        ? (isDark ? const Color(0xFFFCD34D) : const Color(0xFF92400E))
        : (isDark ? AppColors.paleGreen : AppColors.darkGreen);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: badgeBg,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            stage.status,
            style: textTheme.labelMedium?.copyWith(
              color: badgeFg,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          stage.meaning,
          style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurface),
        ),
        const SizedBox(height: 3),
        Text(
          'Next step: ${stage.action}',
          style: textTheme.labelSmall?.copyWith(color: colorScheme.primary),
        ),
      ],
    );
  }
}
