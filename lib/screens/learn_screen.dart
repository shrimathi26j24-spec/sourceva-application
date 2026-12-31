import 'package:flutter/material.dart';

import 'package:sourceva/data/dashboard_data.dart';
import 'package:sourceva/models/dashboard_models.dart';
import 'package:sourceva/screens/bookmarks_screen.dart';
import 'package:sourceva/screens/search_screen.dart';
import 'package:sourceva/screens/topic_detail_screen.dart';
import 'package:sourceva/utils/responsive.dart';
import 'package:sourceva/widgets/dashboard_cards.dart';
import 'package:sourceva/widgets/responsive_layout.dart';

/// Learning modules tab reusing dashboard topics, completion, and bookmarks.
class LearnScreen extends StatefulWidget {
  const LearnScreen({
    super.key,
    required this.completedTopicIds,
    required this.bookmarkedTopicIds,
    required this.onToggleTopicCompleted,
    required this.onToggleTopicBookmark,
    this.bookmarkedRefIds = const {},
    this.onToggleRefBookmark,
    this.onClearAllBookmarks,
  });

  final Set<String> completedTopicIds;
  final Set<String> bookmarkedTopicIds;
  final ValueChanged<String> onToggleTopicCompleted;
  final ValueChanged<String> onToggleTopicBookmark;
  final Set<String> bookmarkedRefIds;
  final ValueChanged<String>? onToggleRefBookmark;
  final Future<void> Function()? onClearAllBookmarks;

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

  void _openTopicDetail(FeaturedTopic topic) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TopicDetailScreen(
          topic: topic,
          initialIsCompleted: widget.completedTopicIds.contains(topic.id),
          initialIsBookmarked: widget.bookmarkedTopicIds.contains(topic.id),
          onToggleCompleted: widget.onToggleTopicCompleted,
          onToggleBookmark: widget.onToggleTopicBookmark,
        ),
      ),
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
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => BookmarksScreen(
                    completedTopicIds: widget.completedTopicIds,
                    bookmarkedTopicIds: widget.bookmarkedTopicIds,
                    bookmarkedRefIds: widget.bookmarkedRefIds,
                    onToggleTopicCompleted: widget.onToggleTopicCompleted,
                    onToggleTopicBookmark: widget.onToggleTopicBookmark,
                    onToggleRefBookmark: widget.onToggleRefBookmark,
                    onClearAllBookmarks: widget.onClearAllBookmarks,
                  ),
                ),
              );
            },
            tooltip: 'Saved bookmarks',
            icon: const Icon(Icons.bookmark_outline_rounded),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => SearchScreen(
                    completedTopicIds: widget.completedTopicIds,
                    bookmarkedTopicIds: widget.bookmarkedTopicIds,
                    onToggleTopicCompleted: widget.onToggleTopicCompleted,
                    onToggleTopicBookmark: widget.onToggleTopicBookmark,
                  ),
                ),
              );
            },
            tooltip: 'Search all content',
            icon: const Icon(Icons.search_rounded),
          ),
        ],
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
                        isBookmarked:
                            widget.bookmarkedTopicIds.contains(topic.id),
                        onToggleBookmark: () =>
                            widget.onToggleTopicBookmark(topic.id),
                        onTap: () => _openTopicDetail(topic),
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
