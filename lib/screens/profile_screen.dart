import 'package:flutter/material.dart';

import 'package:sourceva/data/dashboard_data.dart';
import 'package:sourceva/data/navigation_data.dart';
import 'package:sourceva/models/dashboard_models.dart';
import 'package:sourceva/models/quiz_attempt.dart';
import 'package:sourceva/screens/bookmarks_screen.dart';
import 'package:sourceva/screens/topic_detail_screen.dart';
import 'package:sourceva/services/profile_service.dart';
import 'package:sourceva/utils/app_colors.dart';
import 'package:sourceva/utils/app_constants.dart';
import 'package:sourceva/utils/responsive.dart';
import 'package:sourceva/widgets/app_status_card.dart';
import 'package:sourceva/widgets/dashboard_cards.dart';
import 'package:sourceva/widgets/quiz_progress_card.dart';
import 'package:sourceva/widgets/responsive_layout.dart';
import 'package:sourceva/widgets/sourceva_logo.dart';

/// User profile screen with editable username, quiz statistics, learning
/// progress, saved bookmarks, completed topics, and confirmed progress reset.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.completedCount,
    required this.bookmarkCount,
    this.username = ProfileService.defaultUsername,
    this.quizStats = QuizProgressStats.empty,
    this.completedTopicIds = const {},
    this.bookmarkedTopicIds = const {},
    this.bookmarkedRefIds = const {},
    this.onUsernameChanged,
    this.onToggleTopicCompleted,
    this.onToggleTopicBookmark,
    this.onToggleRefBookmark,
    this.onClearAllBookmarks,
    this.onResetProgress,
    this.onTakeQuiz,
  });

  final int completedCount;
  final int bookmarkCount;
  final String username;
  final QuizProgressStats quizStats;
  final Set<String> completedTopicIds;
  final Set<String> bookmarkedTopicIds;
  final Set<String> bookmarkedRefIds;
  final ValueChanged<String>? onUsernameChanged;
  final ValueChanged<String>? onToggleTopicCompleted;
  final ValueChanged<String>? onToggleTopicBookmark;
  final ValueChanged<String>? onToggleRefBookmark;
  final Future<void> Function()? onClearAllBookmarks;
  final Future<void> Function()? onResetProgress;
  final VoidCallback? onTakeQuiz;

  List<FeaturedTopic> get _completedTopics => DashboardData.featuredTopics
      .where((topic) => completedTopicIds.contains(topic.id))
      .toList();

  List<FeaturedTopic> get _bookmarkedTopics => DashboardData.featuredTopics
      .where((topic) => bookmarkedTopicIds.contains(topic.id))
      .toList();

  List<ReferenceGuide> get _bookmarkedRefs => NavigationData.referenceGuides
      .where((guide) => bookmarkedRefIds.contains(guide.id))
      .toList();

  Future<void> _showEditUsernameDialog(BuildContext context) async {
    final controller = TextEditingController(text: username);

    final updated = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Edit Username'),
          content: TextField(
            controller: controller,
            autofocus: true,
            maxLength: 32,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.done,
            decoration: const InputDecoration(
              labelText: 'Display Name',
              hintText: 'Enter your name',
              prefixIcon: Icon(Icons.person_rounded),
            ),
            onSubmitted: (value) {
              Navigator.of(dialogContext).pop(value.trim());
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(controller.text.trim());
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );

    controller.dispose();

    if (updated == null || !context.mounted) {
      return;
    }

    final effectiveName =
        updated.isEmpty ? ProfileService.defaultUsername : updated;
    onUsernameChanged?.call(effectiveName);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Username updated to $effectiveName'),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  Future<void> _confirmResetProgress(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Reset All Progress?'),
          content: const Text(
            'This will clear your completed topics, saved bookmarks, quiz attempt history, and verification checklist progress from this device.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(dialogContext).colorScheme.error,
                foregroundColor: Theme.of(dialogContext).colorScheme.onError,
              ),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Reset Progress'),
            ),
          ],
        );
      },
    );

    if (confirmed != true) {
      return;
    }

    if (onResetProgress != null) {
      await onResetProgress!();
    }

    if (!context.mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('All local learning progress has been reset'),
          duration: Duration(seconds: 2),
        ),
      );
  }

  void _openRefGuideSheet(BuildContext context, ReferenceGuide guide) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        final colorScheme = Theme.of(sheetContext).colorScheme;
        final textTheme = Theme.of(sheetContext).textTheme;

        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  guide.category,
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  guide.title,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Text(guide.summary, style: textTheme.bodyMedium),
                const SizedBox(height: 14),
                for (final point in guide.checklist)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.check_circle_rounded,
                          size: 18,
                          color: colorScheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(point, style: textTheme.bodyMedium),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () => Navigator.of(sheetContext).pop(),
                  child: const Text('Done'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _openTopic(BuildContext context, FeaturedTopic topic) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TopicDetailScreen(
          topic: topic,
          initialIsCompleted: completedTopicIds.contains(topic.id),
          initialIsBookmarked: bookmarkedTopicIds.contains(topic.id),
          onToggleCompleted: onToggleTopicCompleted,
          onToggleBookmark: onToggleTopicBookmark,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final spacing = Responsive.cardSpacing(context);

    final completedTopics = _completedTopics;
    final bookmarkedTopics = _bookmarkedTopics;
    final bookmarkedRefs = _bookmarkedRefs;
    final hasBookmarks = bookmarkedTopics.isNotEmpty || bookmarkedRefs.isNotEmpty;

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
                // Profile hero card with editable username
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
                  child: Row(
                    children: [
                      const SourcevaLogo(size: 56, inverted: true),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              username,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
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
                      const SizedBox(width: 8),
                      IconButton.filledTonal(
                        onPressed: () => _showEditUsernameDialog(context),
                        tooltip: 'Edit username',
                        style: IconButton.styleFrom(
                          backgroundColor:
                              AppColors.lightGreen.withValues(alpha: 0.22),
                          foregroundColor: AppColors.white,
                        ),
                        icon: const Icon(Icons.edit_rounded, size: 20),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: spacing + 4),

                // Learning Progress
                DashboardProgressCard(
                  completedCount: completedCount,
                  totalCount: DashboardData.featuredTopics.length,
                ),
                SizedBox(height: spacing + 4),

                // Quiz Statistics
                QuizProgressCard(stats: quizStats),
                if (onTakeQuiz != null) ...[
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: FilledButton.tonalIcon(
                      onPressed: onTakeQuiz,
                      icon: const Icon(Icons.quiz_rounded, size: 18),
                      label: const Text('Take Quiz'),
                    ),
                  ),
                ],
                SizedBox(height: spacing + 4),

                // Activity Summary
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
                      subtitle: 'Across 8 learning categories',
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

                // Bookmarks section
                Row(
                  children: [
                    Text(
                      'Saved Bookmarks',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    TextButton.icon(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => BookmarksScreen(
                              completedTopicIds: completedTopicIds,
                              bookmarkedTopicIds: bookmarkedTopicIds,
                              bookmarkedRefIds: bookmarkedRefIds,
                              onToggleTopicCompleted: onToggleTopicCompleted,
                              onToggleTopicBookmark: onToggleTopicBookmark,
                              onToggleRefBookmark: onToggleRefBookmark,
                              onClearAllBookmarks: onClearAllBookmarks,
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.bookmarks_rounded, size: 17),
                      label: Text('Manage ($bookmarkCount)'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (!hasBookmarks)
                  _EmptySectionCard(
                    icon: Icons.bookmark_border_rounded,
                    title: 'No bookmarks yet',
                    message:
                        'Save topics or reference guides while learning to access them quickly here.',
                  )
                else
                  Card(
                    child: Column(
                      children: [
                        for (var i = 0; i < bookmarkedTopics.length; i++) ...[
                          ListTile(
                            leading: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: colorScheme.primaryContainer,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                bookmarkedTopics[i].icon,
                                size: 20,
                                color: colorScheme.onPrimaryContainer,
                              ),
                            ),
                            title: Text(
                              bookmarkedTopics[i].title,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            subtitle: Text(
                              'Topic  •  ${bookmarkedTopics[i].categoryLabel}',
                              style: textTheme.bodySmall,
                            ),
                            trailing: IconButton(
                              onPressed: onToggleTopicBookmark == null
                                  ? null
                                  : () => onToggleTopicBookmark!(
                                        bookmarkedTopics[i].id,
                                      ),
                              tooltip: 'Remove bookmark',
                              icon: Icon(
                                Icons.bookmark_remove_rounded,
                                color: colorScheme.primary,
                              ),
                            ),
                            onTap: () => _openTopic(context, bookmarkedTopics[i]),
                          ),
                          if (i < bookmarkedTopics.length - 1 ||
                              bookmarkedRefs.isNotEmpty)
                            const Divider(),
                        ],
                        for (var i = 0; i < bookmarkedRefs.length; i++) ...[
                          ListTile(
                            leading: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: colorScheme.primaryContainer,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                bookmarkedRefs[i].icon,
                                size: 20,
                                color: colorScheme.onPrimaryContainer,
                              ),
                            ),
                            title: Text(
                              bookmarkedRefs[i].title,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            subtitle: Text(
                              'Reference  •  ${bookmarkedRefs[i].category}',
                              style: textTheme.bodySmall,
                            ),
                            trailing: IconButton(
                              onPressed: onToggleRefBookmark == null
                                  ? null
                                  : () => onToggleRefBookmark!(
                                        bookmarkedRefs[i].id,
                                      ),
                              tooltip: 'Remove bookmark',
                              icon: Icon(
                                Icons.bookmark_remove_rounded,
                                color: colorScheme.primary,
                              ),
                            ),
                            onTap: () => _openRefGuideSheet(
                              context,
                              bookmarkedRefs[i],
                            ),
                          ),
                          if (i < bookmarkedRefs.length - 1) const Divider(),
                        ],
                      ],
                    ),
                  ),
                SizedBox(height: spacing + 8),

                // Completed Topics section
                Row(
                  children: [
                    Text(
                      'Completed Topics',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${completedTopics.length}/${DashboardData.featuredTopics.length}',
                      style: textTheme.labelMedium?.copyWith(
                        color: colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (completedTopics.isEmpty)
                  _EmptySectionCard(
                    icon: Icons.school_outlined,
                    title: 'No completed topics yet',
                    message:
                        'Open any lesson from Home or Learn and tap Mark as Complete to track your progress.',
                  )
                else
                  Card(
                    child: Column(
                      children: [
                        for (var i = 0; i < completedTopics.length; i++) ...[
                          ListTile(
                            leading: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: colorScheme.primaryContainer,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.check_circle_rounded,
                                size: 20,
                                color: AppColors.success,
                              ),
                            ),
                            title: Text(
                              completedTopics[i].title,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            subtitle: Text(
                              completedTopics[i].categoryLabel,
                              style: textTheme.bodySmall,
                            ),
                            trailing: Icon(
                              Icons.chevron_right_rounded,
                              color: colorScheme.primary,
                            ),
                            onTap: () => _openTopic(context, completedTopics[i]),
                          ),
                          if (i < completedTopics.length - 1) const Divider(),
                        ],
                      ],
                    ),
                  ),
                SizedBox(height: spacing + 8),

                // Reset Progress card
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(
                      color: colorScheme.error.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.restart_alt_rounded,
                              color: colorScheme.error,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Reset Local Progress',
                                style: textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Clears completed topics, saved bookmarks, quiz history, and verification checklist checks. Your username is kept.',
                          style: textTheme.bodySmall,
                        ),
                        const SizedBox(height: 14),
                        OutlinedButton.icon(
                          onPressed: () => _confirmResetProgress(context),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: colorScheme.error,
                            side: BorderSide(
                              color: colorScheme.error.withValues(alpha: 0.5),
                            ),
                          ),
                          icon: const Icon(Icons.delete_outline_rounded),
                          label: const Text('Reset Progress'),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: spacing + 8),

                // App Details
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
                      value:
                          'SQLite v${AppConstants.databaseVersion} (${AppConstants.databaseName})',
                      icon: Icons.storage_rounded,
                    ),
                    AppStatusCard(
                      label: 'Offline Mode',
                      value: 'Ready Offline',
                      subtitle:
                          'Lessons, quizzes, search, bookmarks & progress work offline; links open when online.',
                      icon: Icons.offline_pin_rounded,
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

class _EmptySectionCard extends StatelessWidget {
  const _EmptySectionCard({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: colorScheme.onPrimaryContainer),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(message, style: textTheme.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
