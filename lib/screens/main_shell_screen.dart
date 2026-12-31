import 'package:flutter/material.dart';

import 'package:sourceva/data/dashboard_data.dart';
import 'package:sourceva/data/navigation_data.dart';
import 'package:sourceva/screens/home_screen.dart';
import 'package:sourceva/screens/learn_screen.dart';
import 'package:sourceva/screens/profile_screen.dart';
import 'package:sourceva/screens/quiz_screen.dart';
import 'package:sourceva/screens/references_screen.dart';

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
  late int _currentIndex;
  final Set<String> _completedTopicIds = {
    ...DashboardData.initialCompletedTopicIds,
  };
  final Set<String> _bookmarkedTopicIds = {
    ...DashboardData.initialBookmarkedTopicIds,
  };
  final Set<String> _bookmarkedRefIds = {'ref-source-checklist'};

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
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
            onGoHome: () => _selectTab(NavTab.home),
          ),
          ReferencesScreen(
            bookmarkedIds: _bookmarkedRefIds,
            onToggleBookmark: _toggleBookmark,
          ),
          ProfileScreen(
            completedCount: _completedTopicIds.length,
            bookmarkCount: _bookmarkedRefIds.length + _bookmarkedTopicIds.length,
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
