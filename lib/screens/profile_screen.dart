import 'package:flutter/material.dart';

import 'package:sourceva/data/dashboard_data.dart';
import 'package:sourceva/models/quiz_attempt.dart';
import 'package:sourceva/utils/app_colors.dart';
import 'package:sourceva/utils/app_constants.dart';
import 'package:sourceva/utils/responsive.dart';
import 'package:sourceva/widgets/app_status_card.dart';
import 'package:sourceva/widgets/dashboard_cards.dart';
import 'package:sourceva/widgets/quiz_progress_card.dart';
import 'package:sourceva/widgets/responsive_layout.dart';
import 'package:sourceva/widgets/sourceva_logo.dart';

/// User profile and application details tab.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.completedCount,
    required this.bookmarkCount,
    this.quizStats = QuizProgressStats.empty,
  });

  final int completedCount;
  final int bookmarkCount;
  final QuizProgressStats quizStats;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final spacing = Responsive.cardSpacing(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Profile hero card
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.darkGreen, AppColors.emeraldGreen],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    children: [
                      const SourcevaLogo(size: 56, inverted: true),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Sourceva Learner',
                              style: textTheme.titleLarge?.copyWith(
                                color: AppColors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              AppConstants.appTagline,
                              style: textTheme.bodyMedium?.copyWith(
                                color: AppColors.lightGreen.withValues(
                                  alpha: 0.9,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: spacing + 4),
                DashboardProgressCard(
                  completedCount: completedCount,
                  totalCount: DashboardData.featuredTopics.length,
                ),
                SizedBox(height: spacing + 4),
                QuizProgressCard(stats: quizStats),
                SizedBox(height: spacing + 4),
                Text(
                  'Activity Summary',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                ResponsiveCardGrid(
                  spacing: spacing,
                  children: [
                    AppStatusCard(
                      label: 'Lessons Completed',
                      value: '$completedCount',
                      subtitle: 'Across learning categories',
                      icon: Icons.check_circle_rounded,
                    ),
                    AppStatusCard(
                      label: 'Saved Bookmarks',
                      value: '$bookmarkCount',
                      subtitle: 'Topics, guides & checklists',
                      icon: Icons.bookmark_rounded,
                    ),
                  ],
                ),
                SizedBox(height: spacing + 8),
                Text(
                  'App Details',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                const ResponsiveCardGrid(
                  spacing: 12,
                  children: [
                    AppStatusCard(
                      label: 'Application Name',
                      value: AppConstants.appName,
                      icon: Icons.apps_rounded,
                    ),
                    AppStatusCard(
                      label: 'Package Name',
                      value: AppConstants.packageName,
                      icon: Icons.inventory_2_rounded,
                    ),
                    AppStatusCard(
                      label: 'App ID',
                      value: '${AppConstants.appId}',
                      icon: Icons.tag_rounded,
                    ),
                    AppStatusCard(
                      label: 'Local Storage',
                      value: 'SQLite (${AppConstants.databaseName})',
                      icon: Icons.storage_rounded,
                    ),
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
