import 'package:flutter/material.dart';

import 'package:sourceva/data/dashboard_data.dart';
import 'package:sourceva/data/navigation_data.dart';
import 'package:sourceva/models/quiz_attempt.dart';
import 'package:sourceva/screens/home_screen.dart';
import 'package:sourceva/screens/learn_screen.dart';
import 'package:sourceva/screens/profile_screen.dart';
import 'package:sourceva/screens/quiz_screen.dart';
import 'package:sourceva/screens/references_screen.dart';
import 'package:sourceva/services/app_storage_service.dart';
import 'package:sourceva/services/checklist_service.dart';
import 'package:sourceva/services/profile_service.dart';
import 'package:sourceva/services/quiz_progress_service.dart';
import 'package:sourceva/services/source_service.dart';

/// Main app shell hosting five persistent bottom navigation tabs with
/// SQLite-backed profile, quiz scores, bookmarks, learning progress, and
/// checklist persistence.
class MainShellScreen extends StatefulWidget {
  const MainShellScreen({
    super.key,
    this.initialIndex = NavTab.home,
  });

  final int initialIndex;

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  final AppStorageService _storageService = AppStorageService();
  final QuizProgressService _quizProgressService = QuizProgressService();
  final ChecklistService _checklistService = ChecklistService();
  final ProfileService _profileService = ProfileService();
  final SourceService _sourceService = SourceService();
  final Set<String> _completedTopicIds = {
    ...DashboardData.initialCompletedTopicIds,
  };
  final Set<String> _bookmarkedTopicIds = {
    ...DashboardData.initialBookmarkedTopicIds,
  };
  final Set<String> _bookmarkedRefIds = {
    ...AppStorageService.initialBookmarkedRefIds,
  };

  late int _currentIndex;
  String _username = ProfileService.defaultUsername;
  QuizProgressStats _quizStats = QuizProgressStats.empty;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _loadLocalState();
  }

  Future<void> _loadLocalState() async {
    try {
      await _sourceService.initialize();
    } catch (_) {
      // Non-blocking in environments without bundled SQLite/assets.
    }
    final stats = await _quizProgressService.loadStats();
    final savedUsername = await _profileService.loadUsername();
    final learningState = await _storageService.loadLearningState();
    if (!mounted) {
      return;
    }
    setState(() {
      _quizStats = stats;
      _username = savedUsername;
      _completedTopicIds
        ..clear()
        ..addAll(learningState.completedTopicIds);
      _bookmarkedTopicIds
        ..clear()
        ..addAll(learningState.bookmarkedTopicIds);
      _bookmarkedRefIds
        ..clear()
        ..addAll(learningState.bookmarkedRefIds);
    });
  }

  Future<void> _updateUsername(String nextUsername) async {
    setState(() {
      _username = nextUsername;
    });
    await _profileService.saveUsername(nextUsername);
  }

  Future<void> _clearAllBookmarks() async {
    await _storageService.clearBookmarks();
    if (!mounted) {
      return;
    }
    setState(() {
      _bookmarkedTopicIds.clear();
      _bookmarkedRefIds.clear();
    });
  }

  Future<void> _resetAllProgress() async {
    final emptyStats = await _quizProgressService.clearHistory();
    await _checklistService.resetAll();
    await _storageService.resetLearningAndBookmarks();
    if (!mounted) {
      return;
    }
    setState(() {
      _completedTopicIds.clear();
      _bookmarkedTopicIds.clear();
      _bookmarkedRefIds.clear();
      _quizStats = emptyStats;
    });
  }

  void _handleQuizProgressUpdated(QuizProgressStats stats) {
    setState(() {
      _quizStats = stats;
    });
  }

  void _selectTab(int index) {
    if (index == _currentIndex) {
      return;
    }
    setState(() {
      _currentIndex = index;
    });
  }

  void _toggleTopicCompleted(String topicId) {
    final nowCompleted = !_completedTopicIds.contains(topicId);
    setState(() {
      if (nowCompleted) {
        _completedTopicIds.add(topicId);
      } else {
        _completedTopicIds.remove(topicId);
      }
    });
    _storageService.setTopicCompleted(topicId, nowCompleted);
  }

  void _toggleTopicBookmark(String topicId) {
    final nowBookmarked = !_bookmarkedTopicIds.contains(topicId);
    setState(() {
      if (nowBookmarked) {
        _bookmarkedTopicIds.add(topicId);
      } else {
        _bookmarkedTopicIds.remove(topicId);
      }
    });
    _storageService.setBookmarked(
      itemType: BookmarkType.topic,
      itemId: topicId,
      isBookmarked: nowBookmarked,
    );
  }

  void _toggleBookmark(String refId) {
    final nowBookmarked = !_bookmarkedRefIds.contains(refId);
    setState(() {
      if (nowBookmarked) {
        _bookmarkedRefIds.add(refId);
      } else {
        _bookmarkedRefIds.remove(refId);
      }
    });
    _storageService.setBookmarked(
      itemType: BookmarkType.reference,
      itemId: refId,
      isBookmarked: nowBookmarked,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          HomeScreen(
            completedTopicIds: _completedTopicIds,
            bookmarkedTopicIds: _bookmarkedTopicIds,
            bookmarkedRefIds: _bookmarkedRefIds,
            onToggleTopicCompleted: _toggleTopicCompleted,
            onToggleTopicBookmark: _toggleTopicBookmark,
            onToggleRefBookmark: _toggleBookmark,
            onClearAllBookmarks: _clearAllBookmarks,
            onNavigateToTab: _selectTab,
            checklistService: _checklistService,
          ),
          LearnScreen(
            completedTopicIds: _completedTopicIds,
            bookmarkedTopicIds: _bookmarkedTopicIds,
            bookmarkedRefIds: _bookmarkedRefIds,
            onToggleTopicCompleted: _toggleTopicCompleted,
            onToggleTopicBookmark: _toggleTopicBookmark,
            onToggleRefBookmark: _toggleBookmark,
            onClearAllBookmarks: _clearAllBookmarks,
          ),
          QuizScreen(
            progressService: _quizProgressService,
            onProgressUpdated: _handleQuizProgressUpdated,
            onGoHome: () => _selectTab(NavTab.home),
          ),
          ReferencesScreen(
            bookmarkedIds: _bookmarkedRefIds,
            onToggleBookmark: _toggleBookmark,
            completedTopicIds: _completedTopicIds,
            bookmarkedTopicIds: _bookmarkedTopicIds,
            onToggleTopicCompleted: _toggleTopicCompleted,
            onToggleTopicBookmark: _toggleTopicBookmark,
            onClearAllBookmarks: _clearAllBookmarks,
            checklistService: _checklistService,
          ),
          ProfileScreen(
            username: _username,
            completedCount: _completedTopicIds.length,
            bookmarkCount: _bookmarkedRefIds.length + _bookmarkedTopicIds.length,
            quizStats: _quizStats,
            completedTopicIds: _completedTopicIds,
            bookmarkedTopicIds: _bookmarkedTopicIds,
            bookmarkedRefIds: _bookmarkedRefIds,
            onUsernameChanged: _updateUsername,
            onToggleTopicCompleted: _toggleTopicCompleted,
            onToggleTopicBookmark: _toggleTopicBookmark,
            onToggleRefBookmark: _toggleBookmark,
            onClearAllBookmarks: _clearAllBookmarks,
            onResetProgress: _resetAllProgress,
            onTakeQuiz: () => _selectTab(NavTab.quiz),
          ),
        ],
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: colorScheme.outlineVariant),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: _selectTab,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book_rounded),
              label: 'Learn',
            ),
            NavigationDestination(
              icon: Icon(Icons.quiz_outlined),
              selectedIcon: Icon(Icons.quiz_rounded),
              label: 'Quiz',
            ),
            NavigationDestination(
              icon: Icon(Icons.library_books_outlined),
              selectedIcon: Icon(Icons.library_books_rounded),
              label: 'References',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
