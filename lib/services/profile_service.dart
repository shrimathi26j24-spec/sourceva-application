import 'package:sqflite/sqflite.dart';

import 'package:sourceva/data/app_database.dart';

/// Persists local user profile preferences (such as username) in SQLite.
/// Falls back to in-memory storage when SQLite is unavailable (e.g. tests).
class ProfileService {
  ProfileService({AppDatabase? database})
      : _database = database ?? AppDatabase.instance;

  static const String defaultUsername = 'Sourceva Learner';
  static const String _usernameKey = 'username';

  final AppDatabase _database;
  String _memoryUsername = defaultUsername;

  Future<String> loadUsername() async {
    try {
      final db = await _database.database;
      final rows = await db.query(
        AppDatabase.userPreferencesTable,
        where: 'pref_key = ?',
        whereArgs: [_usernameKey],
        limit: 1,
      );
      if (rows.isNotEmpty) {
        final stored = (rows.first['pref_value'] as String? ?? '').trim();
        if (stored.isNotEmpty) {
          _memoryUsername = stored;
          return stored;
        }
      }
      return _memoryUsername;
    } catch (_) {
      return _memoryUsername;
    }
  }

  Future<bool> saveUsername(String username) async {
    final trimmed = username.trim();
    final effective = trimmed.isEmpty ? defaultUsername : trimmed;
    _memoryUsername = effective;

    try {
      final db = await _database.database;
      await db.insert(
        AppDatabase.userPreferencesTable,
        {
          'pref_key': _usernameKey,
          'pref_value': effective,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      return true;
    } catch (_) {
      return false;
    }
  }
}
