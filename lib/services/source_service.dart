import 'package:sqflite/sqflite.dart';

import 'package:sourceva/data/app_database.dart';
import 'package:sourceva/data/local_json_data.dart';
import 'package:sourceva/models/source_item.dart';

class SourceService {
  SourceService({
    AppDatabase? database,
    LocalJsonData? localJsonData,
  })  : _database = database ?? AppDatabase.instance,
        _localJsonData = localJsonData ?? const LocalJsonData();

  final AppDatabase _database;
  final LocalJsonData _localJsonData;

  Future<void> initialize() async {
    final db = await _database.database;
    final countResult = Sqflite.firstIntValue(
      await db.rawQuery(
        'SELECT COUNT(*) FROM ${AppDatabase.sourceItemsTable}',
      ),
    );

    if ((countResult ?? 0) == 0) {
      final seedItems = await _localJsonData.loadSeedItems();
      if (seedItems.isEmpty) {
        return;
      }

      final batch = db.batch();
      for (final item in seedItems) {
        batch.insert(AppDatabase.sourceItemsTable, item.toMap());
      }
      await batch.commit(noResult: true);
    }
  }

  Future<List<SourceItem>> getItems() async {
    final db = await _database.database;
    final rows = await db.query(
      AppDatabase.sourceItemsTable,
      orderBy: 'created_at DESC',
    );
    return rows.map(SourceItem.fromMap).toList();
  }

  Future<int> insertItem(SourceItem item) async {
    final db = await _database.database;
    return db.insert(AppDatabase.sourceItemsTable, item.toMap());
  }
}
