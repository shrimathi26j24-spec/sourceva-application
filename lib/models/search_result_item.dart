import 'package:flutter/material.dart';

import 'package:sourceva/models/dashboard_models.dart';

enum SearchResultType {
  topic,
  definition,
  governmentConcept,
  reference,
}

extension SearchResultTypeLabel on SearchResultType {
  String get label {
    switch (this) {
      case SearchResultType.topic:
        return 'Topics';
      case SearchResultType.definition:
        return 'Definitions';
      case SearchResultType.governmentConcept:
        return 'Government';
      case SearchResultType.reference:
        return 'References';
    }
  }

  String get singularLabel {
    switch (this) {
      case SearchResultType.topic:
        return 'Topic';
      case SearchResultType.definition:
        return 'Definition';
      case SearchResultType.governmentConcept:
        return 'Gov Concept';
      case SearchResultType.reference:
        return 'Reference';
    }
  }
}

/// Unified local search result across topics, definitions, government
/// concepts, and reference materials.
class SearchResultItem {
  const SearchResultItem({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.snippet,
    required this.searchableText,
    required this.icon,
    this.topic,
    this.checklist,
    this.url,
  });

  final String id;
  final SearchResultType type;
  final String title;
  final String subtitle;
  final String snippet;
  final String searchableText;
  final IconData icon;
  final FeaturedTopic? topic;
  final List<String>? checklist;
  final String? url;
}
