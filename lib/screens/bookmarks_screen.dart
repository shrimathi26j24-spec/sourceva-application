import 'package:flutter/material.dart';

import 'package:sourceva/data/dashboard_data.dart';
import 'package:sourceva/data/navigation_data.dart';
import 'package:sourceva/models/dashboard_models.dart';
import 'package:sourceva/screens/topic_detail_screen.dart';
import 'package:sourceva/utils/app_colors.dart';
import 'package:sourceva/widgets/responsive_layout.dart';

enum _BookmarkFilter { all, topics, references }

/// Dedicated screen to search, filter, view, remove (with undo), and clear
/// saved learning topics and reference materials.
class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({
    super.key,
    required this.completedTopicIds,
    required this.bookmarkedTopicIds,
    required this.bookmarkedRefIds,
    this.onToggleTopicCompleted,
    this.onToggleTopicBookmark,
    this.onToggleRefBookmark,
    this.onClearAllBookmarks,
  });

  final Set<String> completedTopicIds;
  final Set<String> bookmarkedTopicIds;
  final Set<String> bookmarkedRefIds;
  final ValueChanged<String>? onToggleTopicCompleted;
  final ValueChanged<String>? onToggleTopicBookmark;
  final ValueChanged<String>? onToggleRefBookmark;
  final Future<void> Function()? onClearAllBookmarks;

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  final TextEditingController _searchController = TextEditingController();

  late Set<String> _completedTopicIds;
  late Set<String> _bookmarkedTopicIds;
  late Set<String> _bookmarkedRefIds;

  _BookmarkFilter _filter = _BookmarkFilter.all;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _completedTopicIds = {...widget.completedTopicIds};
    _bookmarkedTopicIds = {...widget.bookmarkedTopicIds};
    _bookmarkedRefIds = {...widget.bookmarkedRefIds};
  }

  String get _normalizedQuery => _query.trim().toLowerCase();

  List<FeaturedTopic> get _savedTopics {
    return DashboardData.featuredTopics.where((topic) {
      if (!_bookmarkedTopicIds.contains(topic.id)) {
        return false;
      }
      if (_normalizedQuery.isEmpty) {
        return true;
      }
      return topic.title.toLowerCase().contains(_normalizedQuery) ||
          topic.categoryLabel.toLowerCase().contains(_normalizedQuery) ||
          topic.summary.toLowerCase().contains(_normalizedQuery);
    }).toList();
  }

  List<ReferenceGuide> get _savedRefs {
    return NavigationData.referenceGuides.where((guide) {
      if (!_bookmarkedRefIds.contains(guide.id)) {
        return false;
      }
      if (_normalizedQuery.isEmpty) {
        return true;
      }
      return guide.title.toLowerCase().contains(_normalizedQuery) ||
          guide.category.toLowerCase().contains(_normalizedQuery) ||
          guide.summary.toLowerCase().contains(_normalizedQuery);
    }).toList();
  }

  int get _totalSaved => _bookmarkedTopicIds.length + _bookmarkedRefIds.length;

  void _toggleTopicCompleted(String topicId) {
    setState(() {
      if (_completedTopicIds.contains(topicId)) {
        _completedTopicIds.remove(topicId);
      } else {
        _completedTopicIds.add(topicId);
      }
    });
    widget.onToggleTopicCompleted?.call(topicId);
  }

  void _removeTopicBookmark(FeaturedTopic topic) {
    setState(() {
      _bookmarkedTopicIds.remove(topic.id);
    });
    widget.onToggleTopicBookmark?.call(topic.id);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Removed "${topic.title}"'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              if (!mounted) {
                return;
              }
              setState(() {
                _bookmarkedTopicIds.add(topic.id);
              });
              widget.onToggleTopicBookmark?.call(topic.id);
            },
          ),
        ),
      );
  }

  void _removeRefBookmark(ReferenceGuide guide) {
    setState(() {
      _bookmarkedRefIds.remove(guide.id);
    });
    widget.onToggleRefBookmark?.call(guide.id);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Removed "${guide.title}"'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              if (!mounted) {
                return;
              }
              setState(() {
                _bookmarkedRefIds.add(guide.id);
              });
              widget.onToggleRefBookmark?.call(guide.id);
            },
          ),
        ),
      );
  }

  Future<void> _confirmClearAll() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Clear all bookmarks?'),
          content: const Text(
            'This will remove all saved learning topics and reference guides from your bookmarks.',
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
              child: const Text('Clear All'),
            ),
          ],
        );
      },
    );

    if (confirmed != true) {
      return;
    }

    if (widget.onClearAllBookmarks != null) {
      await widget.onClearAllBookmarks!();
    } else {
      for (final id in List<String>.from(_bookmarkedTopicIds)) {
        widget.onToggleTopicBookmark?.call(id);
      }
      for (final id in List<String>.from(_bookmarkedRefIds)) {
        widget.onToggleRefBookmark?.call(id);
      }
    }

    if (!mounted) {
      return;
    }

    setState(() {
      _bookmarkedTopicIds.clear();
      _bookmarkedRefIds.clear();
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('All bookmarks cleared'),
          duration: Duration(seconds: 2),
        ),
      );
  }

  void _openTopic(FeaturedTopic topic) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TopicDetailScreen(
          topic: topic,
          initialIsCompleted: _completedTopicIds.contains(topic.id),
          initialIsBookmarked: _bookmarkedTopicIds.contains(topic.id),
          onToggleCompleted: _toggleTopicCompleted,
          onToggleBookmark: (topicId) {
            setState(() {
              if (_bookmarkedTopicIds.contains(topicId)) {
                _bookmarkedTopicIds.remove(topicId);
              } else {
                _bookmarkedTopicIds.add(topicId);
              }
            });
            widget.onToggleTopicBookmark?.call(topicId);
          },
        ),
      ),
    );
  }

  void _openGuideSheet(ReferenceGuide guide) {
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

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final topics = _savedTopics;
    final refs = _savedRefs;
    final showTopics =
        _filter == _BookmarkFilter.all || _filter == _BookmarkFilter.topics;
    final showRefs =
        _filter == _BookmarkFilter.all || _filter == _BookmarkFilter.references;
    final visibleCount =
        (showTopics ? topics.length : 0) + (showRefs ? refs.length : 0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Bookmarks'),
        actions: [
          if (_totalSaved > 0)
            IconButton(
              onPressed: _confirmClearAll,
              tooltip: 'Clear all bookmarks',
              icon: const Icon(Icons.delete_sweep_rounded),
            ),
        ],
      ),
      body: SafeArea(
        child: ResponsiveContainer(
          maxWidth: 780,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Search saved items
              TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    _query = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search saved topics and references...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              _query = '';
                            });
                          },
                          tooltip: 'Clear search',
                          icon: const Icon(Icons.close_rounded),
                        ),
                ),
              ),
              const SizedBox(height: 12),

              // Filter chips with counts
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ChoiceChip(
                      label: Text('All ($_totalSaved)'),
                      selected: _filter == _BookmarkFilter.all,
                      onSelected: (_) => setState(() {
                        _filter = _BookmarkFilter.all;
                      }),
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: Text('Topics (${_bookmarkedTopicIds.length})'),
                      selected: _filter == _BookmarkFilter.topics,
                      onSelected: (_) => setState(() {
                        _filter = _BookmarkFilter.topics;
                      }),
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: Text('References (${_bookmarkedRefIds.length})'),
                      selected: _filter == _BookmarkFilter.references,
                      onSelected: (_) => setState(() {
                        _filter = _BookmarkFilter.references;
                      }),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              Expanded(
                child: visibleCount == 0
                    ? _EmptyBookmarksState(
                        hasAnyBookmarks: _totalSaved > 0,
                        onResetFilters: () {
                          _searchController.clear();
                          setState(() {
                            _query = '';
                            _filter = _BookmarkFilter.all;
                          });
                        },
                      )
                    : ListView(
                        physics: const BouncingScrollPhysics(),
                        children: [
                          if (showTopics && topics.isNotEmpty) ...[
                            Text(
                              'Learning Topics',
                              style: textTheme.titleSmall?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            for (final topic in topics) ...[
                              Card(
                                child: ListTile(
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 6,
                                  ),
                                  leading: Container(
                                    width: 44,
                                    height: 44,
                                    decoration: BoxDecoration(
                                      color: colorScheme.primaryContainer,
                                      borderRadius: BorderRadius.circular(13),
                                    ),
                                    child: Icon(
                                      topic.icon,
                                      color: colorScheme.onPrimaryContainer,
                                    ),
                                  ),
                                  title: Text(
                                    topic.title,
                                    style: textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  subtitle: Padding(
                                    padding: const EdgeInsets.only(top: 3),
                                    child: Row(
                                      children: [
                                        Flexible(
                                          child: Text(
                                            topic.categoryLabel,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: textTheme.bodySmall,
                                          ),
                                        ),
                                        if (_completedTopicIds
                                            .contains(topic.id)) ...[
                                          const SizedBox(width: 6),
                                          Icon(
                                            Icons.check_circle_rounded,
                                            size: 14,
                                            color: isDark
                                                ? AppColors.paleGreen
                                                : AppColors.success,
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                  trailing: IconButton(
                                    onPressed: () =>
                                        _removeTopicBookmark(topic),
                                    tooltip: 'Remove bookmark',
                                    icon: Icon(
                                      Icons.bookmark_remove_rounded,
                                      color: colorScheme.primary,
                                    ),
                                  ),
                                  onTap: () => _openTopic(topic),
                                ),
                              ),
                              const SizedBox(height: 10),
                            ],
                          ],
                          if (showRefs && refs.isNotEmpty) ...[
                            if (showTopics && topics.isNotEmpty)
                              const SizedBox(height: 8),
                            Text(
                              'Reference Materials',
                              style: textTheme.titleSmall?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            for (final guide in refs) ...[
                              Card(
                                child: ListTile(
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 6,
                                  ),
                                  leading: Container(
                                    width: 44,
                                    height: 44,
                                    decoration: BoxDecoration(
                                      color: colorScheme.primaryContainer,
                                      borderRadius: BorderRadius.circular(13),
                                    ),
                                    child: Icon(
                                      guide.icon,
                                      color: colorScheme.onPrimaryContainer,
                                    ),
                                  ),
                                  title: Text(
                                    guide.title,
                                    style: textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  subtitle: Text(
                                    '${guide.category}  •  Reference guide',
                                    style: textTheme.bodySmall,
                                  ),
                                  trailing: IconButton(
                                    onPressed: () => _removeRefBookmark(guide),
                                    tooltip: 'Remove bookmark',
                                    icon: Icon(
                                      Icons.bookmark_remove_rounded,
                                      color: colorScheme.primary,
                                    ),
                                  ),
                                  onTap: () => _openGuideSheet(guide),
                                ),
                              ),
                              const SizedBox(height: 10),
                            ],
                          ],
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyBookmarksState extends StatelessWidget {
  const _EmptyBookmarksState({
    required this.hasAnyBookmarks,
    required this.onResetFilters,
  });

  final bool hasAnyBookmarks;
  final VoidCallback onResetFilters;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(
                  hasAnyBookmarks
                      ? Icons.search_off_rounded
                      : Icons.bookmark_border_rounded,
                  size: 30,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                hasAnyBookmarks
                    ? 'No matching bookmarks'
                    : 'No saved bookmarks yet',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                hasAnyBookmarks
                    ? 'Try a different keyword or switch the filter back to All.'
                    : 'Tap the bookmark icon on any learning topic or reference guide to save it for quick offline access.',
                textAlign: TextAlign.center,
                style: textTheme.bodySmall,
              ),
              if (hasAnyBookmarks) ...[
                const SizedBox(height: 16),
                FilledButton.tonal(
                  onPressed: onResetFilters,
                  child: const Text('Reset Filters'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
