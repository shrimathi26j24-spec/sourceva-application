import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import 'package:sourceva/utils/app_constants.dart';

/// Central SQLite database for Sourceva (`sourceva.db`).
///
/// Stores:
/// - `source_items`: seeded local JSON items
/// - `verification_checklist` & `verification_meta`: manual checklist state
/// - `quiz_attempts`: completed quiz history and scores
/// - `user_preferences`: username, onboarding status, and app flags
/// - `learning_progress`: completed topic tracking
/// - `bookmarks`: saved topics and reference guides
class AppDatabase {
  AppDatabase._();

  static final AppDatabase instance = AppDatabase._();

  static const String sourceItemsTable = 'source_items';
  static const String checklistTable = 'verification_checklist';
  static const String checklistMetaTable = 'verification_meta';
  static const String quizAttemptsTable = 'quiz_attempts';
  static const String userPreferencesTable = 'user_preferences';
  static const String learningProgressTable = 'learning_progress';
  static const String bookmarksTable = 'bookmarks';

  Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, AppConstants.databaseName);

    return openDatabase(
      path,
      version: AppConstants.databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $sourceItemsTable (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT NOT NULL DEFAULT '',
        created_at TEXT NOT NULL
      )
    ''');
    await _createChecklistTables(db);
    await _createQuizAttemptsTable(db);
    await _createUserPreferencesTable(db);
    await _createLearningAndBookmarksTables(db);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await _createChecklistTables(db);
    }
    if (oldVersion < 3) {
      await _createQuizAttemptsTable(db);
    }
    if (oldVersion < 4) {
      await _createUserPreferencesTable(db);
    }
    if (oldVersion < 5) {
      await _createLearningAndBookmarksTables(db);
    }
  }

  Future<void> _createChecklistTables(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS $checklistTable (
        item_id TEXT PRIMARY KEY,
        is_checked INTEGER NOT NULL DEFAULT 0,
        updated_at TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE IF NOT EXISTS $checklistMetaTable (
        meta_key TEXT PRIMARY KEY,
        meta_value TEXT NOT NULL
      )
    ''');
  }

  Future<void> _createQuizAttemptsTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS $quizAttemptsTable (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        category TEXT NOT NULL,
        total_questions INTEGER NOT NULL,
        correct_answers INTEGER NOT NULL,
        score_percent REAL NOT NULL,
        completed_at TEXT NOT NULL
      )
    ''');
  }

  Future<void> _createUserPreferencesTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS $userPreferencesTable (
        pref_key TEXT PRIMARY KEY,
        pref_value TEXT NOT NULL
      )
    ''');
  }

  Future<void> _createLearningAndBookmarksTables(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS $learningProgressTable (
        topic_id TEXT PRIMARY KEY,
        is_completed INTEGER NOT NULL DEFAULT 0,
        completed_at TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE IF NOT EXISTS $bookmarksTable (
        item_type TEXT NOT NULL,
        item_id TEXT NOT NULL,
        created_at TEXT NOT NULL,
        PRIMARY KEY (item_type, item_id)
      )
    ''');
  }

  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }
}
