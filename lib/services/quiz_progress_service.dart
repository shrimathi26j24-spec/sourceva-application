import 'package:sourceva/data/app_database.dart';
import 'package:sourceva/models/quiz_attempt.dart';

/// Persists completed quiz attempts locally in SQLite and computes
/// aggregate score and performance metrics.
/// Falls back to in-memory storage when SQLite is unavailable (e.g. tests).
class QuizProgressService {
  QuizProgressService({AppDatabase? database})
      : _database = database ?? AppDatabase.instance;

  final AppDatabase _database;
  final List<QuizAttempt> _memoryAttempts = [];

  Future<QuizProgressStats> loadStats() async {
    try {
      final db = await _database.database;
      final rows = await db.query(
        AppDatabase.quizAttemptsTable,
        orderBy: 'completed_at DESC, id DESC',
      );
      final attempts = rows.map(QuizAttempt.fromMap).toList();
      _memoryAttempts
        ..clear()
        ..addAll(attempts);
      return QuizProgressStats.fromAttempts(attempts, persistedToDisk: true);
    } catch (_) {
      return QuizProgressStats.fromAttempts(
        List<QuizAttempt>.from(_memoryAttempts),
        persistedToDisk: false,
      );
    }
  }

  Future<QuizProgressStats> recordAttempt(QuizAttempt attempt) async {
    var persisted = false;
    try {
      final db = await _database.database;
      await db.insert(AppDatabase.quizAttemptsTable, attempt.toMap());
      persisted = true;
    } catch (_) {
      persisted = false;
    }

    if (persisted) {
      return loadStats();
    }

    _memoryAttempts.insert(0, attempt);
    return QuizProgressStats.fromAttempts(
      List<QuizAttempt>.from(_memoryAttempts),
      persistedToDisk: false,
    );
  }

  Future<QuizProgressStats> clearHistory() async {
    _memoryAttempts.clear();
    try {
      final db = await _database.database;
      await db.delete(AppDatabase.quizAttemptsTable);
      return QuizProgressStats.fromAttempts(const [], persistedToDisk: true);
    } catch (_) {
      return QuizProgressStats.fromAttempts(const [], persistedToDisk: false);
    }
  }
}
