import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:sourceva/data/dashboard_data.dart';
import 'package:sourceva/data/quiz_bank_data.dart';
import 'package:sourceva/main.dart';
import 'package:sourceva/models/quiz_attempt.dart';
import 'package:sourceva/models/search_result_item.dart';
import 'package:sourceva/screens/bookmarks_screen.dart';
import 'package:sourceva/screens/gov_info_guide_screen.dart';
import 'package:sourceva/screens/home_screen.dart';
import 'package:sourceva/screens/main_shell_screen.dart';
import 'package:sourceva/screens/onboarding_screen.dart';
import 'package:sourceva/screens/profile_screen.dart';
import 'package:sourceva/screens/public_info_guide_screen.dart';
import 'package:sourceva/screens/quiz_screen.dart';
import 'package:sourceva/screens/reference_materials_screen.dart';
import 'package:sourceva/screens/search_screen.dart';
import 'package:sourceva/screens/source_verification_guide_screen.dart';
import 'package:sourceva/screens/splash_screen.dart';
import 'package:sourceva/screens/topic_detail_screen.dart';
import 'package:sourceva/screens/verification_checklist_screen.dart';
import 'package:sourceva/services/app_storage_service.dart';
import 'package:sourceva/services/external_link_service.dart';
import 'package:sourceva/services/local_search_service.dart';
import 'package:sourceva/utils/app_colors.dart';
import 'package:sourceva/utils/app_constants.dart';
import 'package:sourceva/utils/app_theme.dart';
import 'package:sourceva/utils/responsive.dart';
import 'package:sourceva/widgets/onboarding_page_indicator.dart';
import 'package:sourceva/widgets/quiz_progress_card.dart';
import 'package:sourceva/widgets/quiz_results_view.dart';
import 'package:sourceva/widgets/sourceva_logo.dart';

void main() {
  test('configures Material 3 dark green, light green, and white theme', () {
    final light = AppTheme.lightTheme;

    expect(light.useMaterial3, isTrue);
    expect(light.colorScheme.primary, AppColors.darkGreen);
    expect(light.colorScheme.primaryContainer, AppColors.lightGreen);
    expect(light.colorScheme.surface, AppColors.white);
  });

  testWidgets('splash screen automatically navigates to onboarding', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SourcevaApp());

    expect(find.byType(SourcevaLogo), findsOneWidget);
    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text(AppConstants.appTagline), findsOneWidget);

    await tester.pump(AppConstants.splashDuration);
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingScreen), findsOneWidget);
    expect(find.text('Explore Public Information'), findsOneWidget);
  });

  testWidgets('onboarding advances through all three slides to main shell', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const OnboardingScreen(),
      ),
    );

    expect(find.byType(OnboardingPageIndicator), findsOneWidget);
    expect(find.text('Explore Public Information'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Check Source Reliability'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Test Your Knowledge'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.byType(MainShellScreen), findsOneWidget);
  });

  testWidgets('onboarding Skip button navigates directly to main shell', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const OnboardingScreen(),
      ),
    );

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.byType(MainShellScreen), findsOneWidget);
  });

  testWidgets('switches across all five bottom navigation tabs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const MainShellScreen(),
      ),
    );

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Welcome back!'), findsOneWidget);

    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();
    expect(find.text('Build your verification skills step by step.'), findsOneWidget);

    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 32'), findsOneWidget);

    await tester.tap(find.text('References'));
    await tester.pumpAndSettle();
    expect(find.text('5-Step Source Reliability Checklist'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Sourceva Learner'), findsOneWidget);
    expect(find.text(AppConstants.packageName), findsOneWidget);

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back!'), findsOneWidget);
  });

  testWidgets('Quick Quiz shortcut navigates to Quiz tab', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const MainShellScreen(),
      ),
    );

    await tester.tap(find.text('Quick Quiz'));
    await tester.pumpAndSettle();

    expect(find.text('Question 1 of 32'), findsOneWidget);
  });

  test('configures 8 learning categories with matching topics', () {
    expect(DashboardData.learningCategories.length, 8);
    expect(
      DashboardData.learningCategories.map((c) => c.title),
      containsAll([
        'Public Information Sources',
        'Official Government Departments',
        'Public Services',
        'Reliable Information',
        'Misinformation',
        'Source Verification',
        'Government Procedures',
        'Citizen Rights & RTI',
      ]),
    );
    expect(DashboardData.featuredTopics.length, 8);
  });

  testWidgets('renders all dashboard sections on compact width', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const HomeScreen(),
      ),
    );

    expect(find.text('Welcome back!'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Learning Progress'), findsOneWidget);
    expect(find.text('Quick Quiz'), findsOneWidget);
    expect(find.text('Reference'), findsOneWidget);
    expect(find.text('Learning Categories'), findsOneWidget);
    expect(find.text('Check the Date First'), findsOneWidget);
    expect(find.text('Featured Topics'), findsOneWidget);
  });

  testWidgets('filters topics via search and cycles daily tips', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1024, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const HomeScreen(),
      ),
    );

    await tester.tap(find.text('Next tip'));
    await tester.pump();
    expect(find.text('Follow the Citation Back'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Open Data');
    await tester.pump();
    expect(find.text('Navigating Open Data Portals'), findsOneWidget);
    expect(find.text('1 shown'), findsOneWidget);
  });

  testWidgets('topic detail screen shows all sections and toggles bookmark', (
    WidgetTester tester,
  ) async {
    final topic = DashboardData.featuredTopics.first;
    bool bookmarked = false;
    bool completed = false;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: TopicDetailScreen(
          topic: topic,
          initialIsCompleted: false,
          initialIsBookmarked: false,
          onToggleBookmark: (_) => bookmarked = !bookmarked,
          onToggleCompleted: (_) => completed = !completed,
        ),
      ),
    );

    expect(find.text('Simple Explanation'), findsOneWidget);
    expect(find.text('Important Points'), findsOneWidget);
    expect(find.text('Examples'), findsOneWidget);
    expect(find.text('Step-by-Step Guidance'), findsOneWidget);
    expect(find.text('Key Takeaways'), findsOneWidget);

    await tester.tap(find.text('Save'));
    await tester.pump();
    expect(bookmarked, isTrue);
    expect(find.text('Saved'), findsOneWidget);

    await tester.tap(find.text('Mark as Complete'));
    await tester.pump();
    expect(completed, isTrue);
    expect(find.text('Mark Incomplete'), findsOneWidget);
  });

  testWidgets('renders all Public Information Guide sections', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const PublicInfoGuideScreen(),
      ),
    );

    expect(find.text('Public Information Guide'), findsOneWidget);
    expect(find.text('What Are Public Information Sources?'), findsOneWidget);
    expect(find.text('Types of Sources'), findsOneWidget);
    expect(find.text('Official vs. Unofficial Sources'), findsOneWidget);
    expect(find.text('Government Websites'), findsOneWidget);
    expect(find.text('Public Service Portals'), findsOneWidget);
    expect(find.text('Why It Matters'), findsOneWidget);
  });

  testWidgets('renders all Government Information Guide sections', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const GovInfoGuideScreen(),
      ),
    );

    expect(find.text('Government Information Guide'), findsOneWidget);
    expect(find.text('Government Departments'), findsOneWidget);
    expect(find.text('Public Services'), findsOneWidget);
    expect(find.text('Application Procedures'), findsOneWidget);
    expect(find.text('Eligibility Criteria'), findsOneWidget);
    expect(find.text('Required Documents'), findsOneWidget);
    expect(find.text('Application Status'), findsOneWidget);
  });

  testWidgets('renders all Source Verification Guide sections', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const SourceVerificationGuideScreen(),
      ),
    );

    expect(find.text('Source Verification Guide'), findsOneWidget);
    expect(find.text('Domain Checking'), findsOneWidget);
    expect(find.text('Publisher Identification'), findsOneWidget);
    expect(find.text('Publication Dates'), findsOneWidget);
    expect(find.text('Official References'), findsOneWidget);
    expect(find.text('Contact Information'), findsOneWidget);
    expect(find.text('Suspicious Websites'), findsOneWidget);
    expect(find.text('Information Comparison'), findsOneWidget);
  });

  testWidgets('verification checklist toggles items and stays manual-only', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const VerificationChecklistScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Verification Checklist'), findsOneWidget);
    expect(
      find.textContaining('does not automatically scan, verify, or certify'),
      findsOneWidget,
    );
    expect(find.text('0%'), findsOneWidget);

    await tester.tap(find.text('I checked the real domain ending'));
    await tester.pump();
    expect(find.text('10%'), findsOneWidget);
    expect(find.text('Manual review in progress'), findsOneWidget);
  });

  test('quiz bank has 32 four-option questions across all 8 categories', () {
    expect(QuizBankData.questions.length, greaterThanOrEqualTo(30));
    expect(QuizBankData.questions.length, 32);

    for (final category in QuizBankData.categoryNames) {
      final count = QuizBankData.questions
          .where((q) => q.category == category)
          .length;
      expect(count, 4, reason: 'Expected 4 questions for $category');
    }

    for (final q in QuizBankData.questions) {
      expect(q.options.length, 4);
      expect(q.correctIndex, inInclusiveRange(0, 3));
      expect(q.explanation.trim(), isNotEmpty);
    }

    final firstRun = QuizBankData.buildQuiz(randomize: true, random: Random(7));
    final secondRun = QuizBankData.buildQuiz(randomize: true, random: Random(99));
    expect(firstRun.length, 32);
    expect(
      firstRun.map((q) => q.question).toList(),
      isNot(equals(secondRun.map((q) => q.question).toList())),
    );

    // Ensure shuffled options still map to the exact original correct answer text.
    final original = QuizBankData.questions.first;
    final originalAnswer = original.options[original.correctIndex];
    final shuffledMatch = firstRun.firstWhere(
      (q) => q.question == original.question,
    );
    expect(
      shuffledMatch.options[shuffledMatch.correctIndex],
      originalAnswer,
    );
  });

  testWidgets('MCQ quiz supports four options, submit, feedback, and next', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const QuizScreen(randomize: false),
      ),
    );

    expect(find.text('Question 1 of 32'), findsOneWidget);
    expect(find.text('A'), findsOneWidget);
    expect(find.text('B'), findsOneWidget);
    expect(find.text('C'), findsOneWidget);
    expect(find.text('D'), findsOneWidget);
    expect(find.text('Submit Answer'), findsOneWidget);

    await tester.tap(find.text('The original official report or primary dataset'));
    await tester.pump();
    await tester.tap(find.text('Submit Answer'));
    await tester.pump();

    expect(find.text('Correct Answer!'), findsOneWidget);
    expect(find.text('Next Question'), findsOneWidget);

    await tester.tap(find.text('Next Question'));
    await tester.pump();
    expect(find.text('Question 2 of 32'), findsOneWidget);
  });

  testWidgets('quiz results display stats, percentage, retake, and home', (
    WidgetTester tester,
  ) async {
    bool retaken = false;
    bool wentHome = false;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Scaffold(
          body: SingleChildScrollView(
            child: QuizResultsView(
              totalQuestions: 10,
              correctAnswers: 8,
              questionResults: const {
                0: true,
                1: true,
                2: false,
                3: true,
                4: true,
                5: true,
                6: false,
                7: true,
                8: true,
                9: true,
              },
              onRetake: () => retaken = true,
              onGoHome: () => wentHome = true,
            ),
          ),
        ),
      ),
    );

    expect(find.text('80%'), findsOneWidget);
    expect(find.text('Great Verification Skills!'), findsOneWidget);
    expect(find.text('Total'), findsOneWidget);
    expect(find.text('Correct'), findsOneWidget);
    expect(find.text('Incorrect'), findsOneWidget);
    expect(find.text('10'), findsNWidgets(2));
    expect(find.text('8'), findsNWidgets(2));
    expect(find.text('2'), findsNWidgets(2));
    expect(find.text('Question Breakdown'), findsOneWidget);

    await tester.ensureVisible(find.text('Retake Quiz'));
    await tester.tap(find.text('Retake Quiz'));
    expect(retaken, isTrue);

    await tester.ensureVisible(find.text('Back to Home'));
    await tester.tap(find.text('Back to Home'));
    expect(wentHome, isTrue);
  });

  test('QuizProgressStats calculates averages and performance accurately', () {
    final empty = QuizProgressStats.fromAttempts(const []);
    expect(empty.completedQuizzes, 0);
    expect(empty.averageScorePercent, 0);
    expect(empty.performanceLevel, 'Not started');

    final stats = QuizProgressStats.fromAttempts([
      QuizAttempt.fromCounts(
        category: 'All Categories',
        totalQuestions: 10,
        correctAnswers: 9,
      ),
      QuizAttempt.fromCounts(
        category: 'Misinformation',
        totalQuestions: 4,
        correctAnswers: 3,
      ),
      QuizAttempt.fromCounts(
        category: 'Public Services',
        totalQuestions: 4,
        correctAnswers: 2,
      ),
    ]);

    expect(stats.completedQuizzes, 3);
    expect(stats.totalQuestionsAnswered, 18);
    expect(stats.totalCorrectAnswers, 14);
    // (90 + 75 + 50) / 3 = 71.67 -> 72
    expect(stats.averageScorePercent, 72);
    expect(stats.bestScorePercent, 90);
    expect(stats.performanceLevel, 'Developing');
    expect(stats.recentAttempts.length, 3);
  });

  testWidgets('QuizProgressCard renders completed quizzes and averages', (
    WidgetTester tester,
  ) async {
    final stats = QuizProgressStats.fromAttempts([
      QuizAttempt.fromCounts(
        category: 'Source Verification',
        totalQuestions: 4,
        correctAnswers: 4,
        completedAt: DateTime(2026, 12, 31),
      ),
      QuizAttempt.fromCounts(
        category: 'Public Services',
        totalQuestions: 4,
        correctAnswers: 3,
        completedAt: DateTime(2026, 12, 30),
      ),
    ]);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Scaffold(body: QuizProgressCard(stats: stats)),
      ),
    );

    expect(find.text('Quiz Performance'), findsOneWidget);
    expect(find.text('Strong'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('88%'), findsOneWidget);
    expect(find.text('100%'), findsOneWidget);
    expect(find.text('Source Verification'), findsOneWidget);
  });

  testWidgets('ReferenceMaterialsScreen displays glossary, FAQs, and official links', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const ReferenceMaterialsScreen(),
      ),
    );

    expect(find.text('Reference Materials'), findsOneWidget);
    expect(find.text('Key Definitions'), findsOneWidget);
    expect(find.text('Government Terminology'), findsOneWidget);
    expect(find.text('Verification Guidelines'), findsOneWidget);
    expect(find.text('Frequently Asked Questions'), findsOneWidget);
    expect(find.text('Official Government Links'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'DigiLocker');
    await tester.pump();
    expect(find.text('DigiLocker'), findsOneWidget);
    expect(find.text('https://www.digilocker.gov.in'), findsOneWidget);
  });

  test('LocalSearchService searches all four content categories offline', () {
    const service = LocalSearchService();
    final index = service.buildIndex();

    expect(
      service.search('Open Data', filterType: SearchResultType.topic, index: index),
      isNotEmpty,
    );
    expect(
      service.search(
        'Primary Source',
        filterType: SearchResultType.definition,
        index: index,
      ),
      isNotEmpty,
    );
    expect(
      service.search(
        'Gazette',
        filterType: SearchResultType.governmentConcept,
        index: index,
      ),
      isNotEmpty,
    );
    expect(
      service.search(
        'DigiLocker',
        filterType: SearchResultType.reference,
        index: index,
      ),
      isNotEmpty,
    );
    expect(service.search('zzznonexistenttermzzz', index: index), isEmpty);
  });

  testWidgets('SearchScreen displays results and no-result message', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const SearchScreen(),
      ),
    );

    expect(find.text('Try searching for'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Gazette');
    await tester.pump();
    expect(find.text('Official Gazette'), findsOneWidget);
    expect(find.textContaining('found'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'zzznonexistenttermzzz');
    await tester.pump();
    expect(find.text('No results found'), findsOneWidget);
    expect(find.text('Clear Search'), findsOneWidget);
  });

  testWidgets('ProfileScreen edits username and confirms reset progress', (
    WidgetTester tester,
  ) async {
    String currentName = 'Sourceva Learner';
    bool didReset = false;

    await tester.pumpWidget(
      StatefulBuilder(
        builder: (context, setState) {
          return MaterialApp(
            theme: AppTheme.lightTheme,
            home: ProfileScreen(
              username: currentName,
              completedCount: 1,
              bookmarkCount: 2,
              completedTopicIds: const {'topic-open-data'},
              bookmarkedTopicIds: const {'topic-source-verification'},
              bookmarkedRefIds: const {'ref-source-checklist'},
              onUsernameChanged: (next) {
                setState(() {
                  currentName = next;
                });
              },
              onResetProgress: () async {
                didReset = true;
              },
            ),
          );
        },
      ),
    );

    expect(find.text('Sourceva Learner'), findsOneWidget);
    expect(find.text('Navigating Open Data Portals'), findsOneWidget);
    expect(find.text('Cross-Checking Sources Step by Step'), findsOneWidget);
    expect(find.text('5-Step Source Reliability Checklist'), findsOneWidget);

    await tester.tap(find.byTooltip('Edit username'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Alex Rivera');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Alex Rivera'), findsOneWidget);

    await tester.ensureVisible(find.text('Reset Progress'));
    await tester.tap(find.text('Reset Progress'));
    await tester.pumpAndSettle();
    expect(find.text('Reset All Progress?'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(didReset, isFalse);

    await tester.tap(find.text('Reset Progress'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Reset Progress'));
    await tester.pumpAndSettle();
    expect(didReset, isTrue);
  });

  test('AppStorageService tracks onboarding, progress, bookmarks, and reset', () async {
    final storage = AppStorageService();

    expect(await storage.isOnboardingCompleted(), isFalse);
    await storage.setOnboardingCompleted(true);
    expect(await storage.isOnboardingCompleted(), isTrue);

    final initial = await storage.loadLearningState();
    expect(initial.completedTopicIds, isNotEmpty);
    expect(initial.bookmarkedTopicIds, isNotEmpty);
    expect(initial.bookmarkedRefIds, isNotEmpty);

    await storage.setTopicCompleted('topic-misinformation', true);
    await storage.setBookmarked(
      itemType: BookmarkType.topic,
      itemId: 'topic-misinformation',
      isBookmarked: true,
    );
    final updated = await storage.loadLearningState();
    expect(updated.completedTopicIds, contains('topic-misinformation'));
    expect(updated.bookmarkedTopicIds, contains('topic-misinformation'));

    await storage.resetLearningAndBookmarks();
    final afterReset = await storage.loadLearningState();
    expect(afterReset.completedTopicIds, isEmpty);
    expect(afterReset.bookmarkedTopicIds, isEmpty);
    expect(afterReset.bookmarkedRefIds, isEmpty);
  });

  testWidgets('SplashScreen skips onboarding when already completed', (
    WidgetTester tester,
  ) async {
    final storage = AppStorageService();
    await storage.setOnboardingCompleted(true);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: SplashScreen(storageService: storage),
      ),
    );
    await tester.pump(AppConstants.splashDuration);
    await tester.pumpAndSettle();

    expect(find.byType(MainShellScreen), findsOneWidget);
  });

  testWidgets('BookmarksScreen filters, removes with undo, and clears all', (
    WidgetTester tester,
  ) async {
    bool cleared = false;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: BookmarksScreen(
          completedTopicIds: const {'topic-open-data'},
          bookmarkedTopicIds: const {'topic-source-verification'},
          bookmarkedRefIds: const {'ref-source-checklist'},
          onClearAllBookmarks: () async {
            cleared = true;
          },
        ),
      ),
    );

    expect(find.text('Saved Bookmarks'), findsOneWidget);
    expect(find.text('Cross-Checking Sources Step by Step'), findsOneWidget);
    expect(find.text('5-Step Source Reliability Checklist'), findsOneWidget);

    await tester.tap(find.text('Topics (1)'));
    await tester.pump();
    expect(find.text('Cross-Checking Sources Step by Step'), findsOneWidget);
    expect(find.text('5-Step Source Reliability Checklist'), findsNothing);

    await tester.tap(find.byTooltip('Remove bookmark'));
    await tester.pump();
    expect(find.text('No matching bookmarks'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pump();
    expect(find.text('Cross-Checking Sources Step by Step'), findsOneWidget);

    await tester.tap(find.byTooltip('Clear all bookmarks'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Clear All'));
    await tester.pumpAndSettle();
    expect(cleared, isTrue);
    expect(find.text('No saved bookmarks yet'), findsOneWidget);
  });

  test('ExternalLinkService opens when online and copies when offline', () async {
    Uri? openedUri;
    String? copiedText;

    final onlineService = ExternalLinkService(
      connectivityCheck: (_) async => true,
      urlOpener: (uri) async {
        openedUri = uri;
        return true;
      },
      clipboardWriter: (text) async {
        copiedText = text;
      },
    );

    final onlineStatus = await onlineService.openUrl('https://data.gov.in');
    expect(onlineStatus, LinkOpenStatus.opened);
    expect(openedUri?.host, 'data.gov.in');
    expect(copiedText, isNull);

    final offlineService = ExternalLinkService(
      connectivityCheck: (_) async => false,
      clipboardWriter: (text) async {
        copiedText = text;
      },
    );

    final offlineStatus = await offlineService.openUrl('https://www.india.gov.in');
    expect(offlineStatus, LinkOpenStatus.offlineCopied);
    expect(copiedText, 'https://www.india.gov.in');

    final invalidStatus = await onlineService.openUrl('ftp://invalid-scheme');
    expect(invalidStatus, LinkOpenStatus.invalidUrl);
  });

  testWidgets('complete integration across Home, Profile, Quiz, Search, Checklist, and Bookmarks', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const MainShellScreen(),
      ),
    );
    await tester.pumpAndSettle();

    // Home avatar jumps to Profile tab
    await tester.tap(find.byTooltip('Open profile'));
    await tester.pumpAndSettle();
    expect(find.text('Reset Local Progress'), findsOneWidget);

    // Profile "Take Quiz" button jumps to Quiz tab
    await tester.ensureVisible(find.text('Take Quiz'));
    await tester.tap(find.text('Take Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Submit Answer'), findsOneWidget);

    // Back to Home -> Quick Checklist chip opens VerificationChecklistScreen
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Checklist'));
    await tester.tap(find.text('Checklist'));
    await tester.pumpAndSettle();
    expect(find.text('Verification Checklist'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Home Search button opens SearchScreen
    await tester.tap(find.byTooltip('Search all content'));
    await tester.pumpAndSettle();
    expect(find.text('Search Sourceva'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Home Bookmarks button opens BookmarksScreen
    await tester.tap(find.byTooltip('Saved bookmarks'));
    await tester.pumpAndSettle();
    expect(find.text('Saved Bookmarks'), findsOneWidget);
  });

  test('Responsive breakpoints and grid columns match Material 3 window classes', () {
    expect(Responsive.sizeForWidth(360), ScreenSize.compact);
    expect(Responsive.sizeForWidth(599), ScreenSize.compact);
    expect(Responsive.sizeForWidth(600), ScreenSize.medium);
    expect(Responsive.sizeForWidth(839), ScreenSize.medium);
    expect(Responsive.sizeForWidth(840), ScreenSize.expanded);

    expect(Responsive.gridColumnsForWidth(360), 1);
    expect(Responsive.gridColumnsForWidth(700), 2);
    expect(Responsive.gridColumnsForWidth(1040), 3);
  });

  testWidgets('MainShellScreen renders cleanly across compact, medium, and expanded viewports', (
    WidgetTester tester,
  ) async {
    const sizes = [
      Size(360, 640),
      Size(700, 900),
      Size(1040, 900),
    ];

    for (final size in sizes) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: const MainShellScreen(),
        ),
      );
      await tester.pumpAndSettle();

      for (final tabLabel in const ['Home', 'Learn', 'Quiz', 'Refs', 'Profile']) {
        await tester.tap(find.text(tabLabel));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
    }

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}
