import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:sourceva/models/search_result_item.dart';
import 'package:sourceva/screens/topic_detail_screen.dart';
import 'package:sourceva/services/external_link_service.dart';
import 'package:sourceva/services/local_search_service.dart';
import 'package:sourceva/utils/app_colors.dart';
import 'package:sourceva/widgets/responsive_layout.dart';

/// Unified offline search screen across Sourceva topics, definitions,
/// government concepts, and reference materials.
class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    this.initialQuery = '',
    this.completedTopicIds = const {},
    this.bookmarkedTopicIds = const {},
    this.onToggleTopicCompleted,
    this.onToggleTopicBookmark,
  });

  final String initialQuery;
  final Set<String> completedTopicIds;
  final Set<String> bookmarkedTopicIds;
  final ValueChanged<String>? onToggleTopicCompleted;
  final ValueChanged<String>? onToggleTopicBookmark;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final LocalSearchService _searchService = const LocalSearchService();
  final ExternalLinkService _linkService = const ExternalLinkService();
  late final TextEditingController _controller;
  late final List<SearchResultItem> _index;

  late Set<String> _completedTopicIds;
  late Set<String> _bookmarkedTopicIds;

  String _query = '';
  SearchResultType? _selectedType;

  @override
  void initState() {
    super.initState();
    _index = _searchService.buildIndex();
    _completedTopicIds = {...widget.completedTopicIds};
    _bookmarkedTopicIds = {...widget.bookmarkedTopicIds};
    _query = widget.initialQuery;
    _controller = TextEditingController(text: widget.initialQuery);
  }

  void _applyQuery(String value) {
    setState(() {
      _query = value;
    });
  }

  void _clearSearch() {
    _controller.clear();
    setState(() {
      _query = '';
      _selectedType = null;
    });
  }

  void _openResult(SearchResultItem item) {
    if (item.topic != null) {
      final topic = item.topic!;
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => TopicDetailScreen(
            topic: topic,
            initialIsCompleted: _completedTopicIds.contains(topic.id),
            initialIsBookmarked: _bookmarkedTopicIds.contains(topic.id),
            onToggleCompleted: (id) {
              setState(() {
                if (_completedTopicIds.contains(id)) {
                  _completedTopicIds.remove(id);
                } else {
                  _completedTopicIds.add(id);
                }
              });
              widget.onToggleTopicCompleted?.call(id);
            },
            onToggleBookmark: (id) {
              setState(() {
                if (_bookmarkedTopicIds.contains(id)) {
                  _bookmarkedTopicIds.remove(id);
                } else {
                  _bookmarkedTopicIds.add(id);
                }
              });
              widget.onToggleTopicBookmark?.call(id);
            },
          ),
        ),
      );
      return;
    }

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
                  '${item.type.singularLabel}  •  ${item.subtitle}',
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item.title,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Text(item.snippet, style: textTheme.bodyLarge),
                if (item.checklist != null) ...[
                  const SizedBox(height: 14),
                  for (final step in item.checklist!)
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
                            child: Text(step, style: textTheme.bodyMedium),
                          ),
                        ],
                      ),
                    ),
                ],
                if (item.url != null) ...[
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: colorScheme.outlineVariant),
                    ),
                    child: Text(
                      item.url!,
                      style: textTheme.labelMedium?.copyWith(
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () {
                            Navigator.of(sheetContext).pop();
                            _linkService.openWithFeedback(context, item.url!);
                          },
                          icon: const Icon(Icons.open_in_new_rounded, size: 18),
                          label: const Text('Open Link'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton.icon(
                        onPressed: () async {
                          await Clipboard.setData(
                            ClipboardData(text: item.url!),
                          );
                          if (!sheetContext.mounted) {
                            return;
                          }
                          Navigator.of(sheetContext).pop();
                          if (!mounted) {
                            return;
                          }
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              SnackBar(content: Text('Copied ${item.url!}')),
                            );
                        },
                        icon: const Icon(Icons.copy_rounded, size: 18),
                        label: const Text('Copy'),
                      ),
                    ],
                  ),
                ] else ...[
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () => Navigator.of(sheetContext).pop(),
                    child: const Text('Close'),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final hasQuery = _query.trim().isNotEmpty;
    final results = _searchService.search(
      _query,
      filterType: _selectedType,
      index: _index,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Sourceva'),
      ),
      body: SafeArea(
        child: ResponsiveContainer(
          maxWidth: 780,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Search input
              TextField(
                controller: _controller,
                autofocus: widget.initialQuery.isEmpty,
                onChanged: _applyQuery,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText:
                      'Search topics, definitions, gov terms, or references...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: !hasQuery
                      ? null
                      : IconButton(
                          onPressed: _clearSearch,
                          tooltip: 'Clear search',
                          icon: const Icon(Icons.close_rounded),
                        ),
                ),
              ),
              const SizedBox(height: 12),

              // Filter chips
              SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: const Text('All'),
                        selected: _selectedType == null,
                        onSelected: (_) {
                          setState(() {
                            _selectedType = null;
                          });
                        },
                      ),
                    ),
                    for (final type in SearchResultType.values)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(type.label),
                          selected: _selectedType == type,
                          onSelected: (_) {
                            setState(() {
                              _selectedType = type;
                            });
                          },
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // Content area
              Expanded(
                child: !hasQuery
                    ? _buildSuggestions(context)
                    : results.isEmpty
                        ? _buildNoResults(context)
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Text(
                                  '${results.length} ${results.length == 1 ? 'result' : 'results'} found',
                                  style: textTheme.labelMedium?.copyWith(
                                    color: colorScheme.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: ListView.separated(
                                  physics: const BouncingScrollPhysics(),
                                  itemCount: results.length,
                                  separatorBuilder: (_, __) =>
                                      const SizedBox(height: 10),
                                  itemBuilder: (context, index) {
                                    final item = results[index];
                                    return _SearchResultCard(
                                      item: item,
                                      onTap: () => _openResult(item),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSuggestions(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Try searching for',
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final suggestion in LocalSearchService.suggestedQueries)
                ActionChip(
                  avatar: Icon(
                    Icons.search_rounded,
                    size: 16,
                    color: colorScheme.primary,
                  ),
                  label: Text(suggestion),
                  onPressed: () {
                    _controller.text = suggestion;
                    _controller.selection = TextSelection.fromPosition(
                      TextPosition(offset: suggestion.length),
                    );
                    _applyQuery(suggestion);
                  },
                ),
            ],
          ),
          const SizedBox(height: 20),
          Card(
            color: colorScheme.primaryContainer.withValues(alpha: 0.45),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.offline_bolt_rounded, color: colorScheme.primary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Local offline search indexes ${_index.length} entries across learning topics, key definitions, government concepts, and official reference materials.',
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
    );
  }

  Widget _buildNoResults(BuildContext context) {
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
                  Icons.search_off_rounded,
                  size: 30,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'No results found',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'No matches for "${_query.trim()}". Try a simpler keyword or switch the filter back to All.',
                textAlign: TextAlign.center,
                style: textTheme.bodySmall,
              ),
              const SizedBox(height: 16),
              FilledButton.tonalIcon(
                onPressed: _clearSearch,
                icon: const Icon(Icons.close_rounded, size: 18),
                label: const Text('Clear Search'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchResultCard extends StatelessWidget {
  const _SearchResultCard({
    required this.item,
    required this.onTap,
  });

  final SearchResultItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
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
                  size: 20,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.darkContainer
                                : AppColors.lightGreen,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            item.type.singularLabel,
                            style: textTheme.labelSmall?.copyWith(
                              color: isDark
                                  ? AppColors.paleGreen
                                  : AppColors.darkGreen,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            item.subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.labelSmall,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.title,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.snippet,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: colorScheme.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
