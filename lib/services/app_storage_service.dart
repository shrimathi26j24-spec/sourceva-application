import 'package:sqflite/sqflite.dart';

import 'package:sourceva/data/app_database.dart';
import 'package:sourceva/data/dashboard_data.dart';

class BookmarkType {
  BookmarkType._();

  static const String topic = 'topic';
  static const String reference = 'reference';
}

/// Snapshot of locally stored learning progress and bookmark IDs.
class LearningStorageSnapshot {
  const LearningStorageSnapshot({
    required this.completedTopicIds,
    required this.bookmarkedTopicIds,
    required this.bookmarkedRefIds,
    required this.persistedToDisk,
  });

  final Set<String> completedTopicIds;
  final Set<String> bookmarkedTopicIds;
  final Set<String> bookmarkedRefIds;
  final bool persistedToDisk;
}

/// Unified SQLite persistence service for:
/// - Onboarding completion state (`user_preferences`)
/// - Learning progress (`learning_progress`)
/// - Bookmarks for topics & references (`bookmarks`)
///
/// Falls back cleanly to in-memory storage when SQLite is unavailable
/// (for example, inside widget tests or unsupported desktop previews).
class AppStorageService {
  AppStorageService({AppDatabase? database})
      : _database = database ?? AppDatabase.instance;

  static const String _onboardingCompletedKey = 'onboarding_completed';
  static const String _progressSeededKey = 'progress_seeded';
  static const Set<String> initialBookmarkedRefIds = {'ref-source-checklist'};

  final AppDatabase _database;

  bool _memoryOnboardingCompleted = false;
  bool _memorySeeded = false;
  final Set<String> _memoryCompletedTopicIds = {};
  final Set<String> _memoryBookmarkedTopicIds = {};
  final Set<String> _memoryBookmarkedRefIds = {};

  Future<bool> isOnboardingCompleted() async {
    try {
      final db = await _database.database;
      final rows = await db.query(
        AppDatabase.userPreferencesTable,
        where: 'pref_key = ?',
        whereArgs: [_onboardingCompletedKey],
        limit: 1,
      );
      if (rows.isEmpty) {
        return false;
      }
      final completed = (rows.first['pref_value'] as String? ?? '') == '1';
      _memoryOnboardingCompleted = completed;
      return completed;
    } catch (_) {
      return _memoryOnboardingCompleted;
    }
  }

  Future<bool> setOnboardingCompleted(bool completed) async {
    _memoryOnboardingCompleted = completed;
    try {
      final db = await _database.database;
      await db.insert(
        AppDatabase.userPreferencesTable,
        {
          'pref_key': _onboardingCompletedKey,
          'pref_value': completed ? '1' : '0',
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Loads learning progress and bookmarks from SQLite, seeding initial
  /// starter items exactly once on first app launch.
  Future<LearningStorageSnapshot> loadLearningState() async {
    try {
      final db = await _database.database;
      final seededRows = await db.query(
        AppDatabase.userPreferencesTable,
        where: 'pref_key = ?',
        whereArgs: [_progressSeededKey],
        limit: 1,
      );
      final alreadySeeded = seededRows.isNotEmpty &&
          (seededRows.first['pref_value'] as String? ?? '') == '1';

      if (!alreadySeeded) {
        await _seedInitialLearningState(db);
      }

      final completedRows = await db.query(
        AppDatabase.learningProgressTable,
        where: 'is_completed = 1',
      );
      final bookmarkRows = await db.query(AppDatabase.bookmarksTable);

      final completedIds = completedRows
          .map((row) => row['topic_id'])
          .whereType<String>()
          .toSet();
      final topicBookmarks = <String>{};
      final refBookmarks = <String>{};

      for (final row in bookmarkRows) {
        final type = row['item_type'] as String? ?? '';
        final id = row['item_id'] as String? ?? '';
        if (id.isEmpty) {
          continue;
        }
        if (type == BookmarkType.topic) {
          topicBookmarks.add(id);
        } else if (type == BookmarkType.reference) {
          refBookmarks.add(id);
        }
      }

      _memorySeeded = true;
      _memoryCompletedTopicIds
        ..clear()
        ..addAll(completedIds);
      _memoryBookmarkedTopicIds
        ..clear()
        ..addAll(topicBookmarks);
      _memoryBookmarkedRefIds
        ..clear()
        ..addAll(refBookmarks);

      return LearningStorageSnapshot(
        completedTopicIds: completedIds,
        bookmarkedTopicIds: topicBookmarks,
        bookmarkedRefIds: refBookmarks,
        persistedToDisk: true,
      );
    } catch (_) {
      if (!_memorySeeded) {
        _memorySeeded = true;
        _memoryCompletedTopicIds.addAll(DashboardData.initialCompletedTopicIds);
        _memoryBookmarkedTopicIds
            .addAll(DashboardData.initialBookmarkedTopicIds);
        _memoryBookmarkedRefIds.addAll(initialBookmarkedRefIds);
      }
      return LearningStorageSnapshot(
        completedTopicIds: {..._memoryCompletedTopicIds},
        bookmarkedTopicIds: {..._memoryBookmarkedTopicIds},
        bookmarkedRefIds: {..._memoryBookmarkedRefIds},
        persistedToDisk: false,
      );
    }
  }

  Future<void> _seedInitialLearningState(Database db) async {
    final now = DateTime.now().toIso8601String();
    final batch = db.batch();

    for (final topicId in DashboardData.initialCompletedTopicIds) {
      batch.insert(
        AppDatabase.learningProgressTable,
        {
          'topic_id': topicId,
          'is_completed': 1,
          'completed_at': now,
        },
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }
    for (final topicId in DashboardData.initialBookmarkedTopicIds) {
      batch.insert(
        AppDatabase.bookmarksTable,
        {
          'item_type': BookmarkType.topic,
          'item_id': topicId,
          'created_at': now,
        },
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }
    for (final refId in initialBookmarkedRefIds) {
      batch.insert(
        AppDatabase.bookmarksTable,
        {
          'item_type': BookmarkType.reference,
          'item_id': refId,
          'created_at': now,
        },
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }
    batch.insert(
      AppDatabase.userPreferencesTable,
      {
        'pref_key': _progressSeededKey,
        'pref_value': '1',
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    await batch.commit(noResult: true);
  }

  Future<bool> setTopicCompleted(String topicId, bool isCompleted) async {
    if (isCompleted) {
      _memoryCompletedTopicIds.add(topicId);
    } else {
      _memoryCompletedTopicIds.remove(topicId);
    }

    try {
      final db = await _database.database;
      await db.insert(
        AppDatabase.learningProgressTable,
        {
          'topic_id': topicId,
          'is_completed': isCompleted ? 1 : 0,
          'completed_at': DateTime.now().toIso8601String(),
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> setBookmarked({
    required String itemType,
    required String itemId,
    required bool isBookmarked,
  }) async {
    final targetSet = itemType == BookmarkType.topic
        ? _memoryBookmarkedTopicIds
        : _memoryBookmarkedRefIds;
    if (isBookmarked) {
      targetSet.add(itemId);
    } else {
      targetSet.remove(itemId);
    }

    try {
      final db = await _database.database;
      if (isBookmarked) {
        await db.insert(
          AppDatabase.bookmarksTable,
          {
            'item_type': itemType,
            'item_id': itemId,
            'created_at': DateTime.now().toIso8601String(),
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      } else {
        await db.delete(
          AppDatabase.bookmarksTable,
          where: 'item_type = ? AND item_id = ?',
          whereArgs: [itemType, itemId],
        );
      }
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Removes all saved topic and reference bookmarks while preserving
  /// completed topic progress.
  Future<bool> clearBookmarks() async {
    _memoryBookmarkedTopicIds.clear();
    _memoryBookmarkedRefIds.clear();

    try {
      final db = await _database.database;
      await db.delete(AppDatabase.bookmarksTable);
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Clears completed topics and bookmarks while preserving the seeded marker
  /// so cleared items do not reappear on the next app restart.
  Future<bool> resetLearningAndBookmarks() async {
    _memorySeeded = true;
    _memoryCompletedTopicIds.clear();
    _memoryBookmarkedTopicIds.clear();
    _memoryBookmarkedRefIds.clear();

    try {
      final db = await _database.database;
      final batch = db.batch();
      batch.delete(AppDatabase.learningProgressTable);
      batch.delete(AppDatabase.bookmarksTable);
      batch.insert(
        AppDatabase.userPreferencesTable,
        {
          'pref_key': _progressSeededKey,
          'pref_value': '1',
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      await batch.commit(noResult: true);
      return true;
    } catch (_) {
      return false;
    }
  }
}
