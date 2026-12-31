import 'package:flutter/material.dart';

import 'package:sourceva/models/dashboard_models.dart';
import 'package:sourceva/utils/app_colors.dart';
import 'package:sourceva/widgets/responsive_layout.dart';

/// Detailed learning page presenting explanation, important points, examples,
/// step-by-step guidance, key takeaways, completion toggle, and bookmarking.
class TopicDetailScreen extends StatefulWidget {
  const TopicDetailScreen({
    super.key,
    required this.topic,
    required this.initialIsCompleted,
    required this.initialIsBookmarked,
    this.onToggleCompleted,
    this.onToggleBookmark,
  });

  final FeaturedTopic topic;
  final bool initialIsCompleted;
  final bool initialIsBookmarked;
  final ValueChanged<String>? onToggleCompleted;
  final ValueChanged<String>? onToggleBookmark;

  @override
  State<TopicDetailScreen> createState() => _TopicDetailScreenState();
}

class _TopicDetailScreenState extends State<TopicDetailScreen> {
  late bool _isCompleted;
  late bool _isBookmarked;

  @override
  void initState() {
    super.initState();
    _isCompleted = widget.initialIsCompleted;
    _isBookmarked = widget.initialIsBookmarked;
  }

  void _handleToggleBookmark() {
    setState(() {
      _isBookmarked = !_isBookmarked;
    });
    widget.onToggleBookmark?.call(widget.topic.id);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            _isBookmarked ? 'Topic saved to bookmarks' : 'Removed from bookmarks',
          ),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  void _handleToggleCompleted() {
    setState(() {
      _isCompleted = !_isCompleted;
    });
    widget.onToggleCompleted?.call(widget.topic.id);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final topic = widget.topic;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Topic Details'),
        actions: [
          IconButton(
            onPressed: _handleToggleBookmark,
            tooltip: _isBookmarked ? 'Remove bookmark' : 'Bookmark topic',
            icon: Icon(
              _isBookmarked
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
              color: colorScheme.primary,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveContainer(
            maxWidth: 780,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Hero header card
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
                      Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              topic.icon,
                              color: AppColors.darkGreen,
                              size: 26,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: _isCompleted
                                  ? AppColors.lightGreen
                                  : AppColors.lightGreen.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _isCompleted
                                      ? Icons.check_circle_rounded
                                      : Icons.schedule_rounded,
                                  size: 14,
                                  color: _isCompleted
                                      ? AppColors.darkGreen
                                      : AppColors.lightGreen,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  _isCompleted
                                      ? 'Completed'
                                      : '${topic.readTimeMinutes} min read',
                                  style: textTheme.labelSmall?.copyWith(
                                    color: _isCompleted
                                        ? AppColors.darkGreen
                                        : AppColors.lightGreen,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        '${topic.categoryLabel}  •  ${topic.difficulty}',
                        style: textTheme.labelMedium?.copyWith(
                          color: AppColors.lightGreen,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        topic.title,
                        style: textTheme.headlineSmall?.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        topic.summary,
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.lightGreen.withValues(alpha: 0.92),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // 1. Simple Explanation
                _SectionCard(
                  title: 'Simple Explanation',
                  icon: Icons.menu_book_rounded,
                  child: Text(
                    topic.explanation,
                    style: textTheme.bodyLarge,
                  ),
                ),
                const SizedBox(height: 14),

                // 2. Important Points
                _SectionCard(
                  title: 'Important Points',
                  icon: Icons.priority_high_rounded,
                  child: Column(
                    children: [
                      for (var i = 0; i < topic.importantPoints.length; i++) ...[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: colorScheme.primary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                topic.importantPoints[i],
                                style: textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurface,
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (i < topic.importantPoints.length - 1)
                          const SizedBox(height: 10),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // 3. Practical Examples
                _SectionCard(
                  title: 'Examples',
                  icon: Icons.compare_arrows_rounded,
                  child: Column(
                    children: [
                      for (var i = 0; i < topic.examples.length; i++) ...[
                        _ExampleTile(example: topic.examples[i]),
                        if (i < topic.examples.length - 1)
                          const SizedBox(height: 12),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // 4. Step-by-Step Guidance
                _SectionCard(
                  title: 'Step-by-Step Guidance',
                  icon: Icons.format_list_numbered_rounded,
                  child: Column(
                    children: [
                      for (var i = 0; i < topic.steps.length; i++) ...[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 28,
                              height: 28,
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
                              child: Padding(
                                padding: const EdgeInsets.only(top: 3),
                                child: Text(
                                  topic.steps[i],
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (i < topic.steps.length - 1)
                          const SizedBox(height: 12),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // 5. Key Takeaways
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
                        Row(
                          children: [
                            Icon(
                              Icons.lightbulb_rounded,
                              color: colorScheme.primary,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Key Takeaways',
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        for (var i = 0; i < topic.takeaways.length; i++) ...[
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
                                  topic.takeaways[i],
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (i < topic.takeaways.length - 1)
                            const SizedBox(height: 10),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            border: Border(top: BorderSide(color: colorScheme.outlineVariant)),
          ),
          child: Row(
            children: [
              OutlinedButton.icon(
                onPressed: _handleToggleBookmark,
                icon: Icon(
                  _isBookmarked
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  size: 20,
                ),
                label: Text(_isBookmarked ? 'Saved' : 'Save'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  onPressed: _handleToggleCompleted,
                  icon: Icon(
                    _isCompleted ? Icons.replay_rounded : Icons.check_rounded,
                  ),
                  label: Text(
                    _isCompleted ? 'Mark Incomplete' : 'Mark as Complete',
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

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    icon,
                    size: 18,
                    color: colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            child,
          ],
        ),
      ),
    );
  }
}

class _ExampleTile extends StatelessWidget {
  const _ExampleTile({required this.example});

  final TopicExample example;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final badgeColor = example.isReliable
        ? (isDark ? AppColors.darkContainer : AppColors.lightGreen)
        : AppColors.warning.withValues(alpha: isDark ? 0.25 : 0.14);
    final badgeFg = example.isReliable
        ? (isDark ? AppColors.paleGreen : AppColors.darkGreen)
        : (isDark ? const Color(0xFFFCD34D) : const Color(0xFF92400E));

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  example.title,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: badgeColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      example.isReliable
                          ? Icons.verified_rounded
                          : Icons.warning_amber_rounded,
                      size: 13,
                      color: badgeFg,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      example.isReliable ? 'Reliable' : 'Caution',
                      style: textTheme.labelSmall?.copyWith(
                        color: badgeFg,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            example.scenario,
            style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurface),
          ),
          const SizedBox(height: 6),
          Text(
            example.note,
            style: textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
