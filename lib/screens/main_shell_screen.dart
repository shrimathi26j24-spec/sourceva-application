import 'package:flutter/material.dart';

import 'package:sourceva/data/dashboard_data.dart';
import 'package:sourceva/data/navigation_data.dart';
import 'package:sourceva/models/quiz_attempt.dart';
import 'package:sourceva/screens/home_screen.dart';
import 'package:sourceva/screens/learn_screen.dart';
import 'package:sourceva/screens/profile_screen.dart';
import 'package:sourceva/screens/quiz_screen.dart';
import 'package:sourceva/screens/references_screen.dart';
import 'package:sourceva/services/checklist_service.dart';
import 'package:sourceva/services/profile_service.dart';
import 'package:sourceva/services/quiz_progress_service.dart';

/// Main app shell hosting five persistent bottom navigation tabs.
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
  final QuizProgressService _quizProgressService = QuizProgressService();
  final ChecklistService _checklistService = ChecklistService();
  final ProfileService _profileService = ProfileService();
  final Set<String> _completedTopicIds = {
    ...DashboardData.initialCompletedTopicIds,
  };
  final Set<String> _bookmarkedTopicIds = {
    ...DashboardData.initialBookmarkedTopicIds,
  };
  final Set<String> _bookmarkedRefIds = {'ref-source-checklist'};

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
    final stats = await _quizProgressService.loadStats();
    final savedUsername = await _profileService.loadUsername();
    if (!mounted) {
      return;
    }
    setState(() {
      _quizStats = stats;
      _username = savedUsername;
    });
  }

  Future<void> _updateUsername(String nextUsername) async {
    setState(() {
      _username = nextUsername;
    });
    await _profileService.saveUsername(nextUsername);
  }

  Future<void> _resetAllProgress() async {
    final emptyStats = await _quizProgressService.clearHistory();
    await _checklistService.resetAll();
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
    setState(() {
      if (_completedTopicIds.contains(topicId)) {
        _completedTopicIds.remove(topicId);
      } else {
        _completedTopicIds.add(topicId);
      }
    });
  }

  void _toggleTopicBookmark(String topicId) {
    setState(() {
      if (_bookmarkedTopicIds.contains(topicId)) {
        _bookmarkedTopicIds.remove(topicId);
      } else {
        _bookmarkedTopicIds.add(topicId);
      }
    });
  }

  void _toggleBookmark(String refId) {
    setState(() {
      if (_bookmarkedRefIds.contains(refId)) {
        _bookmarkedRefIds.remove(refId);
      } else {
        _bookmarkedRefIds.add(refId);
      }
    });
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
            onToggleTopicCompleted: _toggleTopicCompleted,
            onToggleTopicBookmark: _toggleTopicBookmark,
            onNavigateToTab: _selectTab,
          ),
          LearnScreen(
            completedTopicIds: _completedTopicIds,
            bookmarkedTopicIds: _bookmarkedTopicIds,
            onToggleTopicCompleted: _toggleTopicCompleted,
            onToggleTopicBookmark: _toggleTopicBookmark,
          ),
          QuizScreen(
            progressService: _quizProgressService,
            onProgressUpdated: _handleQuizProgressUpdated,
            onGoHome: () => _selectTab(NavTab.home),
          ),
          ReferencesScreen(
            bookmarkedIds: _bookmarkedRefIds,
            onToggleBookmark: _toggleBookmark,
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
            onResetProgress: _resetAllProgress,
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
