import 'package:flutter/material.dart';

import 'package:sourceva/data/dashboard_data.dart';
import 'package:sourceva/models/dashboard_models.dart';
import 'package:sourceva/utils/responsive.dart';
import 'package:sourceva/widgets/dashboard_cards.dart';
import 'package:sourceva/widgets/responsive_layout.dart';

/// Learning modules tab reusing dashboard topics and live completion state.
class LearnScreen extends StatefulWidget {
  const LearnScreen({
    super.key,
    required this.completedTopicIds,
    required this.onToggleTopicCompleted,
  });

  final Set<String> completedTopicIds;
  final ValueChanged<String> onToggleTopicCompleted;

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  String _selectedCategoryId = 'all';

  List<FeaturedTopic> get _topics {
    if (_selectedCategoryId == 'all') {
      return DashboardData.featuredTopics;
    }
    return DashboardData.featuredTopics
        .where((topic) => topic.categoryId == _selectedCategoryId)
        .toList();
  }

  void _openLessonSheet(FeaturedTopic topic) {
    final isCompleted = widget.completedTopicIds.contains(topic.id);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        final colorScheme = Theme.of(sheetContext).colorScheme;
        final textTheme = Theme.of(sheetContext).textTheme;

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  '${topic.categoryLabel}  •  ${topic.difficulty}  •  ${topic.readTimeMinutes} min',
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  topic.title,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Text(topic.summary, style: textTheme.bodyLarge),
                const SizedBox(height: 14),
                Text(
                  'Key Takeaways',
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                for (final point in topic.takeaways)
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
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () {
                    widget.onToggleTopicCompleted(topic.id);
                    Navigator.of(sheetContext).pop();
                  },
                  icon: Icon(
                    isCompleted ? Icons.replay_rounded : Icons.check_rounded,
                  ),
                  label: Text(
                    isCompleted ? 'Mark as Incomplete' : 'Mark Lesson Complete',
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final spacing = Responsive.cardSpacing(context);
    final topics = _topics;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Learn'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Build your verification skills step by step.',
                  style: textTheme.bodyMedium,
                ),
                SizedBox(height: spacing),
                DashboardProgressCard(
                  completedCount: widget.completedTopicIds.length,
                  totalCount: DashboardData.featuredTopics.length,
                ),
                SizedBox(height: spacing + 4),
                SizedBox(
                  height: 44,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    itemCount: DashboardData.categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final category = DashboardData.categories[index];
                      final isSelected = category.id == _selectedCategoryId;
                      return ChoiceChip(
                        label: Text(category.title),
                        selected: isSelected,
                        onSelected: (_) {
                          setState(() {
                            _selectedCategoryId = category.id;
                          });
                        },
                      );
                    },
                  ),
                ),
                SizedBox(height: spacing + 4),
                ResponsiveCardGrid(
                  spacing: spacing,
                  children: [
                    for (final topic in topics)
                      FeaturedTopicCard(
                        topic: topic,
                        isCompleted:
                            widget.completedTopicIds.contains(topic.id),
                        onTap: () => _openLessonSheet(topic),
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
