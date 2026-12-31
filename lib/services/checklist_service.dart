import 'package:sqflite/sqflite.dart';

import 'package:sourceva/data/app_database.dart';

class ChecklistProgress {
  const ChecklistProgress({
    required this.checkedIds,
    required this.sourceNote,
    required this.persistedToDisk,
  });

  final Set<String> checkedIds;
  final String sourceNote;
  final bool persistedToDisk;
}

/// Persists manual source-verification checklist progress in SQLite.
/// Falls back cleanly to in-memory state when SQLite is unavailable
/// (for example, in widget tests or non-mobile previews).
class ChecklistService {
  ChecklistService({AppDatabase? database})
      : _database = database ?? AppDatabase.instance;

  static const String _sourceNoteKey = 'source_note';

  final AppDatabase _database;
  final Set<String> _memoryCheckedIds = {};
  String _memorySourceNote = '';

  Future<ChecklistProgress> loadProgress() async {
    try {
      final db = await _database.database;
      final rows = await db.query(
        AppDatabase.checklistTable,
        where: 'is_checked = 1',
      );
      final metaRows = await db.query(
        AppDatabase.checklistMetaTable,
        where: 'meta_key = ?',
        whereArgs: [_sourceNoteKey],
        limit: 1,
      );

      final ids = rows
          .map((row) => row['item_id'])
          .whereType<String>()
          .toSet();
      final note = metaRows.isNotEmpty
          ? (metaRows.first['meta_value'] as String? ?? '')
          : '';

      _memoryCheckedIds
        ..clear()
        ..addAll(ids);
      _memorySourceNote = note;

      return ChecklistProgress(
        checkedIds: ids,
        sourceNote: note,
        persistedToDisk: true,
      );
    } catch (_) {
      return ChecklistProgress(
        checkedIds: {..._memoryCheckedIds},
        sourceNote: _memorySourceNote,
        persistedToDisk: false,
      );
    }
  }

  Future<bool> setItemChecked(String itemId, bool isChecked) async {
    if (isChecked) {
      _memoryCheckedIds.add(itemId);
    } else {
      _memoryCheckedIds.remove(itemId);
    }

    try {
      final db = await _database.database;
      await db.insert(
        AppDatabase.checklistTable,
        {
          'item_id': itemId,
          'is_checked': isChecked ? 1 : 0,
          'updated_at': DateTime.now().toIso8601String(),
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> saveSourceNote(String note) async {
    _memorySourceNote = note;

    try {
      final db = await _database.database;
      await db.insert(
        AppDatabase.checklistMetaTable,
        {
          'meta_key': _sourceNoteKey,
          'meta_value': note,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> resetAll() async {
    _memoryCheckedIds.clear();
    _memorySourceNote = '';

    try {
      final db = await _database.database;
      await db.delete(AppDatabase.checklistTable);
      await db.delete(
        AppDatabase.checklistMetaTable,
        where: 'meta_key = ?',
        whereArgs: [_sourceNoteKey],
      );
      return true;
    } catch (_) {
      return false;
    }
  }
}
