import 'package:flutter/material.dart';

import 'package:sourceva/data/dashboard_data.dart';
import 'package:sourceva/data/navigation_data.dart';
import 'package:sourceva/models/dashboard_models.dart';
import 'package:sourceva/screens/bookmarks_screen.dart';
import 'package:sourceva/screens/gov_info_guide_screen.dart';
import 'package:sourceva/screens/profile_screen.dart';
import 'package:sourceva/screens/public_info_guide_screen.dart';
import 'package:sourceva/screens/quiz_screen.dart';
import 'package:sourceva/screens/reference_materials_screen.dart';
import 'package:sourceva/screens/search_screen.dart';
import 'package:sourceva/screens/source_verification_guide_screen.dart';
import 'package:sourceva/screens/topic_detail_screen.dart';
import 'package:sourceva/screens/verification_checklist_screen.dart';
import 'package:sourceva/services/checklist_service.dart';
import 'package:sourceva/utils/app_colors.dart';
import 'package:sourceva/utils/app_constants.dart';
import 'package:sourceva/utils/responsive.dart';
import 'package:sourceva/widgets/dashboard_cards.dart';
import 'package:sourceva/widgets/responsive_layout.dart';
import 'package:sourceva/widgets/sourceva_logo.dart';

/// Main Sourceva dashboard featuring search, progress, shortcuts, categories,
/// daily tips, and featured learning topics.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    this.completedTopicIds,
    this.bookmarkedTopicIds,
    this.bookmarkedRefIds,
    this.onToggleTopicCompleted,
    this.onToggleTopicBookmark,
    this.onToggleRefBookmark,
    this.onClearAllBookmarks,
    this.onNavigateToTab,
    this.checklistService,
  });

  final Set<String>? completedTopicIds;
  final Set<String>? bookmarkedTopicIds;
  final Set<String>? bookmarkedRefIds;
  final ValueChanged<String>? onToggleTopicCompleted;
  final ValueChanged<String>? onToggleTopicBookmark;
  final ValueChanged<String>? onToggleRefBookmark;
  final Future<void> Function()? onClearAllBookmarks;
  final ValueChanged<int>? onNavigateToTab;
  final ChecklistService? checklistService;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _localCompletedTopicIds = {
    ...DashboardData.initialCompletedTopicIds,
  };
  final Set<String> _localBookmarkedTopicIds = {
    ...DashboardData.initialBookmarkedTopicIds,
  };

  Set<String> get _completedTopicIds =>
      widget.completedTopicIds ?? _localCompletedTopicIds;

  Set<String> get _bookmarkedTopicIds =>
      widget.bookmarkedTopicIds ?? _localBookmarkedTopicIds;

  String _selectedCategoryId = 'all';
  String _searchQuery = '';
  int _tipIndex = 0;

  List<FeaturedTopic> get _filteredTopics {
    final normalizedQuery = _searchQuery.trim().toLowerCase();

    return DashboardData.featuredTopics.where((topic) {
      final matchesCategory = _selectedCategoryId == 'all' ||
          topic.categoryId == _selectedCategoryId;
      if (!matchesCategory) {
        return false;
      }

      if (normalizedQuery.isEmpty) {
        return true;
      }

      return topic.title.toLowerCase().contains(normalizedQuery) ||
          topic.summary.toLowerCase().contains(normalizedQuery) ||
          topic.categoryLabel.toLowerCase().contains(normalizedQuery);
    }).toList();
  }

  void _cycleTip() {
    setState(() {
      _tipIndex = (_tipIndex + 1) % DashboardData.dailyTips.length;
    });
  }

  void _toggleTopicCompleted(String topicId) {
    final externalToggle = widget.onToggleTopicCompleted;
    if (externalToggle != null) {
      externalToggle(topicId);
      return;
    }

    setState(() {
      if (_localCompletedTopicIds.contains(topicId)) {
        _localCompletedTopicIds.remove(topicId);
      } else {
        _localCompletedTopicIds.add(topicId);
      }
    });
  }

  void _toggleTopicBookmark(String topicId) {
    final externalToggle = widget.onToggleTopicBookmark;
    if (externalToggle != null) {
      externalToggle(topicId);
      return;
    }

    setState(() {
      if (_localBookmarkedTopicIds.contains(topicId)) {
        _localBookmarkedTopicIds.remove(topicId);
      } else {
        _localBookmarkedTopicIds.add(topicId);
      }
    });
  }

  void _openTopicDetail(FeaturedTopic topic) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TopicDetailScreen(
          topic: topic,
          initialIsCompleted: _completedTopicIds.contains(topic.id),
          initialIsBookmarked: _bookmarkedTopicIds.contains(topic.id),
          onToggleCompleted: _toggleTopicCompleted,
          onToggleBookmark: _toggleTopicBookmark,
        ),
      ),
    );
  }

  void _openQuickGuide(Widget page) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => page),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final spacing = Responsive.cardSpacing(context);
    final isCompact = Responsive.isCompact(context);
    final filteredTopics = _filteredTopics;
    final currentTip = DashboardData.dailyTips[_tipIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            SourcevaLogo(size: 34),
            SizedBox(width: 10),
            Text(AppConstants.appName),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => BookmarksScreen(
                    completedTopicIds: _completedTopicIds,
                    bookmarkedTopicIds: _bookmarkedTopicIds,
                    bookmarkedRefIds: widget.bookmarkedRefIds ?? const {},
                    onToggleTopicCompleted: _toggleTopicCompleted,
                    onToggleTopicBookmark: _toggleTopicBookmark,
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
                    initialQuery: _searchQuery,
                    completedTopicIds: _completedTopicIds,
                    bookmarkedTopicIds: _bookmarkedTopicIds,
                    onToggleTopicCompleted: _toggleTopicCompleted,
                    onToggleTopicBookmark: _toggleTopicBookmark,
                  ),
                ),
              );
            },
            tooltip: 'Search all content',
            icon: const Icon(Icons.search_rounded),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Tooltip(
              message: 'Open profile',
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () {
                  final navigate = widget.onNavigateToTab;
                  if (navigate != null) {
                    navigate(NavTab.profile);
                  } else {
                    _openQuickGuide(
                      ProfileScreen(
                        completedCount: _completedTopicIds.length,
                        bookmarkCount: _bookmarkedTopicIds.length +
                            (widget.bookmarkedRefIds?.length ?? 0),
                        completedTopicIds: _completedTopicIds,
                        bookmarkedTopicIds: _bookmarkedTopicIds,
                        bookmarkedRefIds: widget.bookmarkedRefIds ?? const {},
                        onToggleTopicCompleted: _toggleTopicCompleted,
                        onToggleTopicBookmark: _toggleTopicBookmark,
                        onToggleRefBookmark: widget.onToggleRefBookmark,
                        onClearAllBookmarks: widget.onClearAllBookmarks,
                      ),
                    );
                  }
                },
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: colorScheme.primaryContainer,
                  child: Icon(
                    Icons.person_rounded,
                    size: 20,
                    color: colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 1. Welcome message banner
                _WelcomeBanner(isCompact: isCompact),
                SizedBox(height: spacing + 4),

                // 2. Search bar
                TextField(
                  controller: _searchController,
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'Search topics, records, or source checks...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _searchQuery.isEmpty
                        ? null
                        : IconButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _searchQuery = '';
                              });
                            },
                            tooltip: 'Clear search',
                            icon: const Icon(Icons.close_rounded),
                          ),
                  ),
                ),
                SizedBox(height: spacing + 4),

                // 3. Progress indicator
                DashboardProgressCard(
                  completedCount: _completedTopicIds.length,
                  totalCount: DashboardData.featuredTopics.length,
                ),
                SizedBox(height: spacing + 8),

                // 4. Quiz & Reference shortcuts
                Text(
                  'Quick Actions',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ShortcutActionCard(
                        title: 'Quick Quiz',
                        subtitle: 'Test verification skills',
                        badgeText: '${NavigationData.starterQuiz.length} Qs',
                        icon: Icons.quiz_rounded,
                        isPrimary: true,
                        onTap: () {
                          final navigate = widget.onNavigateToTab;
                          if (navigate != null) {
                            navigate(NavTab.quiz);
                          } else {
                            _openQuickGuide(const QuizScreen());
                          }
                        },
                      ),
                    ),
                    SizedBox(width: spacing),
                    Expanded(
                      child: ShortcutActionCard(
                        title: 'Reference',
                        subtitle: 'Verified source guides',
                        badgeText: 'Library',
                        icon: Icons.menu_book_rounded,
                        onTap: () {
                          final navigate = widget.onNavigateToTab;
                          if (navigate != null) {
                            navigate(NavTab.references);
                          } else {
                            _openQuickGuide(const ReferenceMaterialsScreen());
                          }
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  child: Row(
                    children: [
                      ActionChip(
                        avatar: Icon(
                          Icons.public_rounded,
                          size: 16,
                          color: colorScheme.primary,
                        ),
                        label: const Text('Public Info Guide'),
                        onPressed: () =>
                            _openQuickGuide(const PublicInfoGuideScreen()),
                      ),
                      const SizedBox(width: 8),
                      ActionChip(
                        avatar: Icon(
                          Icons.account_balance_rounded,
                          size: 16,
                          color: colorScheme.primary,
                        ),
                        label: const Text('Gov Info Guide'),
                        onPressed: () =>
                            _openQuickGuide(const GovInfoGuideScreen()),
                      ),
                      const SizedBox(width: 8),
                      ActionChip(
                        avatar: Icon(
                          Icons.verified_user_rounded,
                          size: 16,
                          color: colorScheme.primary,
                        ),
                        label: const Text('Verification Guide'),
                        onPressed: () => _openQuickGuide(
                          const SourceVerificationGuideScreen(),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ActionChip(
                        avatar: Icon(
                          Icons.checklist_rounded,
                          size: 16,
                          color: colorScheme.primary,
                        ),
                        label: const Text('Checklist'),
                        onPressed: () => _openQuickGuide(
                          VerificationChecklistScreen(
                            service: widget.checklistService,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ActionChip(
                        avatar: Icon(
                          Icons.library_books_rounded,
                          size: 16,
                          color: colorScheme.primary,
                        ),
                        label: const Text('Materials'),
                        onPressed: () => _openQuickGuide(
                          const ReferenceMaterialsScreen(),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: spacing + 8),

                // 5. Learning categories
                Text(
                  'Learning Categories',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 148,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    itemCount: DashboardData.categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final category = DashboardData.categories[index];
                      return CategoryCard(
                        category: category,
                        isSelected: category.id == _selectedCategoryId,
                        onTap: () {
                          setState(() {
                            _selectedCategoryId = category.id;
                          });
                        },
                      );
                    },
                  ),
                ),
                SizedBox(height: spacing + 8),

                // 6. Daily tip card
                DailyTipCard(
                  tip: currentTip,
                  tipIndex: _tipIndex,
                  totalTips: DashboardData.dailyTips.length,
                  onNextTip: _cycleTip,
                ),
                SizedBox(height: spacing + 8),

                // 7. Featured topics
                Row(
                  children: [
                    Text(
                      'Featured Topics',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${filteredTopics.length} shown',
                      style: textTheme.labelMedium?.copyWith(
                        color: colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (filteredTopics.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Icon(
                            Icons.search_off_rounded,
                            size: 36,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'No matching topics found',
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Try a different keyword or select All Topics.',
                            textAlign: TextAlign.center,
                            style: textTheme.bodySmall,
                          ),
                          const SizedBox(height: 12),
                          TextButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _searchQuery = '';
                                _selectedCategoryId = 'all';
                              });
                            },
                            child: const Text('Reset filters'),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  ResponsiveCardGrid(
                    spacing: spacing,
                    children: [
                      for (final topic in filteredTopics)
                        FeaturedTopicCard(
                          topic: topic,
                          isCompleted: _completedTopicIds.contains(topic.id),
                          isBookmarked: _bookmarkedTopicIds.contains(topic.id),
                          onToggleBookmark: () => _toggleTopicBookmark(topic.id),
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

class _WelcomeBanner extends StatelessWidget {
  const _WelcomeBanner({required this.isCompact});

  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.all(isCompact ? 20 : 26),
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.lightGreen.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    AppConstants.appTagline,
                    style: textTheme.labelSmall?.copyWith(
                      color: AppColors.lightGreen,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Welcome back!',
                  style: (isCompact
                          ? textTheme.headlineSmall
                          : textTheme.headlineMedium)
                      ?.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Explore public information, verify sources, and build lasting confidence.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.lightGreen.withValues(alpha: 0.92),
                  ),
                ),
              ],
            ),
          ),
          if (!isCompact) ...[
            const SizedBox(width: 20),
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.lightGreen.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.verified_user_rounded,
                size: 36,
                color: AppColors.lightGreen,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
