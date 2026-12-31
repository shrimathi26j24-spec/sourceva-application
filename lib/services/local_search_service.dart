import 'package:flutter/material.dart';

import 'package:sourceva/data/dashboard_data.dart';
import 'package:sourceva/data/gov_info_guide_data.dart';
import 'package:sourceva/data/navigation_data.dart';
import 'package:sourceva/data/reference_materials_data.dart';
import 'package:sourceva/models/search_result_item.dart';

/// Pure offline local search engine indexing topics, definitions,
/// government concepts/departments/services, and reference materials.
class LocalSearchService {
  const LocalSearchService();

  static const List<String> suggestedQueries = [
    'Primary Source',
    'RTI',
    'ARN',
    'Misinformation',
    'DigiLocker',
    'Public Services',
  ];

  List<SearchResultItem> buildIndex() {
    final results = <SearchResultItem>[];

    // 1. Learning Topics
    for (final topic in DashboardData.featuredTopics) {
      results.add(
        SearchResultItem(
          id: 'topic:${topic.id}',
          type: SearchResultType.topic,
          title: topic.title,
          subtitle: '${topic.categoryLabel}  •  ${topic.difficulty}',
          snippet: topic.summary,
          searchableText: [
            topic.title,
            topic.categoryLabel,
            topic.summary,
            topic.explanation,
            ...topic.importantPoints,
            ...topic.takeaways,
          ].join(' ').toLowerCase(),
          icon: topic.icon,
          topic: topic,
        ),
      );
    }

    // 2. Key Definitions
    for (final entry in ReferenceMaterialsData.definitions) {
      results.add(
        SearchResultItem(
          id: 'def:${entry.term}',
          type: SearchResultType.definition,
          title: entry.term,
          subtitle: 'Key Definition',
          snippet: entry.definition,
          searchableText: '${entry.term} ${entry.definition}'.toLowerCase(),
          icon: Icons.menu_book_rounded,
        ),
      );
    }

    // 3. Government Concepts (Terminology + Departments + Public Services)
    for (final term in ReferenceMaterialsData.governmentTerminology) {
      results.add(
        SearchResultItem(
          id: 'gov-term:${term.term}',
          type: SearchResultType.governmentConcept,
          title: term.term,
          subtitle: 'Government Terminology',
          snippet: term.definition,
          searchableText: '${term.term} ${term.definition}'.toLowerCase(),
          icon: Icons.account_balance_rounded,
        ),
      );
    }
    for (final dept in GovInfoGuideData.departments) {
      results.add(
        SearchResultItem(
          id: 'gov-dept:${dept.name}',
          type: SearchResultType.governmentConcept,
          title: dept.name,
          subtitle: 'Government Department',
          snippet: dept.responsibility,
          searchableText:
              '${dept.name} ${dept.responsibility} ${dept.example}'.toLowerCase(),
          icon: dept.icon,
        ),
      );
    }
    for (final service in GovInfoGuideData.publicServices) {
      results.add(
        SearchResultItem(
          id: 'gov-svc:${service.title}',
          type: SearchResultType.governmentConcept,
          title: service.title,
          subtitle: 'Public Service',
          snippet: service.description,
          searchableText: '${service.title} ${service.description}'.toLowerCase(),
          icon: service.icon,
        ),
      );
    }

    // 4. References (Checklists, Official Links, FAQs)
    for (final guide in NavigationData.referenceGuides) {
      results.add(
        SearchResultItem(
          id: 'ref-guide:${guide.id}',
          type: SearchResultType.reference,
          title: guide.title,
          subtitle: 'Reference Guide  •  ${guide.category}',
          snippet: guide.summary,
          searchableText: [
            guide.title,
            guide.category,
            guide.summary,
            ...guide.checklist,
          ].join(' ').toLowerCase(),
          icon: guide.icon,
          checklist: guide.checklist,
        ),
      );
    }
    for (final link in ReferenceMaterialsData.officialLinks) {
      results.add(
        SearchResultItem(
          id: 'ref-link:${link.url}',
          type: SearchResultType.reference,
          title: link.title,
          subtitle: '${link.organization} (${link.region})',
          snippet: link.purpose,
          searchableText:
              '${link.title} ${link.organization} ${link.url} ${link.region} ${link.purpose}'
                  .toLowerCase(),
          icon: link.icon,
          url: link.url,
        ),
      );
    }
    for (final faq in ReferenceMaterialsData.faqs) {
      results.add(
        SearchResultItem(
          id: 'ref-faq:${faq.question}',
          type: SearchResultType.reference,
          title: faq.question,
          subtitle: 'FAQ',
          snippet: faq.answer,
          searchableText: '${faq.question} ${faq.answer}'.toLowerCase(),
          icon: Icons.help_outline_rounded,
        ),
      );
    }

    return results;
  }

  List<SearchResultItem> search(
    String query, {
    SearchResultType? filterType,
    List<SearchResultItem>? index,
  }) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) {
      return const [];
    }

    final source = index ?? buildIndex();
    final titleMatches = <SearchResultItem>[];
    final bodyMatches = <SearchResultItem>[];

    for (final item in source) {
      if (filterType != null && item.type != filterType) {
        continue;
      }
      if (item.title.toLowerCase().contains(normalized)) {
        titleMatches.add(item);
      } else if (item.searchableText.contains(normalized)) {
        bodyMatches.add(item);
      }
    }

    return [...titleMatches, ...bodyMatches];
  }
}
