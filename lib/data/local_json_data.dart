import 'dart:convert';

import 'package:flutter/services.dart';

import 'package:sourceva/models/source_item.dart';
import 'package:sourceva/utils/app_constants.dart';

class LocalJsonData {
  const LocalJsonData();

  Future<List<SourceItem>> loadSeedItems({
    String assetPath = AppConstants.seedJsonAsset,
  }) async {
    final rawJson = await rootBundle.loadString(assetPath);
    final decoded = jsonDecode(rawJson);

    if (decoded is! List) {
      return const [];
    }

    return decoded
        .whereType<Map<String, dynamic>>()
        .map(SourceItem.fromJson)
        .toList();
  }
}
