import 'package:flutter/material.dart';

import 'package:sourceva/models/dashboard_models.dart';

class DashboardData {
  DashboardData._();

  static const Set<String> initialCompletedTopicIds = {
    'topic-primary-sources',
    'topic-public-records',
  };

  static const List<LearningCategory> categories = [
    LearningCategory(
      id: 'all',
      title: 'All Topics',
      subtitle: 'Complete overview',
      icon: Icons.grid_view_rounded,
      topicCount: 6,
    ),
    LearningCategory(
      id: 'public-info',
      title: 'Public Info',
      subtitle: 'Records & open data',
      icon: Icons.public_rounded,
      topicCount: 2,
    ),
    LearningCategory(
      id: 'reliability',
      title: 'Source Checks',
      subtitle: 'Trust & credibility',
      icon: Icons.verified_user_rounded,
      topicCount: 2,
    ),
    LearningCategory(
      id: 'media',
      title: 'Media Literacy',
      subtitle: 'Claims & context',
      icon: Icons.fact_check_rounded,
      topicCount: 1,
    ),
    LearningCategory(
      id: 'research',
      title: 'Research Skills',
      subtitle: 'Citations & evidence',
      icon: Icons.manage_search_rounded,
      topicCount: 1,
    ),
  ];

  static const List<FeaturedTopic> featuredTopics = [
    FeaturedTopic(
      id: 'topic-public-records',
      categoryId: 'public-info',
      categoryLabel: 'Public Info',
      title: 'Reading Official Public Records',
      summary:
          'Learn how to locate government datasets, check release dates, and interpret published notices accurately.',
      takeaways: [
        'Prefer official government domains and published PDFs.',
        'Always verify the release date and revision history.',
        'Compare summaries with the original raw document.',
      ],
      readTimeMinutes: 5,
      difficulty: 'Beginner',
      icon: Icons.description_rounded,
    ),
    FeaturedTopic(
      id: 'topic-primary-sources',
      categoryId: 'reliability',
      categoryLabel: 'Source Checks',
      title: 'Spotting Primary vs Secondary Sources',
      summary:
          'Trace claims back to their original report, dataset, or firsthand record before sharing or relying on them.',
      takeaways: [
        'Primary sources contain firsthand evidence or original data.',
        'Secondary sources interpret or summarize primary material.',
        'Follow inline links and citations to confirm the origin.',
      ],
      readTimeMinutes: 4,
      difficulty: 'Beginner',
      icon: Icons.verified_rounded,
    ),
    FeaturedTopic(
      id: 'topic-open-data',
      categoryId: 'public-info',
      categoryLabel: 'Public Info',
      title: 'Navigating Open Data Portals',
      summary:
          'Filter civic tables, read metadata definitions, and understand what missing values actually mean.',
      takeaways: [
        'Read column definitions and units before drawing conclusions.',
        'Check update frequency and geographic coverage.',
        'Note whether figures are estimates or finalized totals.',
      ],
      readTimeMinutes: 6,
      difficulty: 'Intermediate',
      icon: Icons.dataset_rounded,
    ),
    FeaturedTopic(
      id: 'topic-credibility-signals',
      categoryId: 'reliability',
      categoryLabel: 'Source Checks',
      title: 'Evaluating Source Credibility Signals',
      summary:
          'Check authorship, editorial standards, funding transparency, and corroboration across independent outlets.',
      takeaways: [
        'Look for named authors and accountable organizations.',
        'Check whether claims are backed by verifiable evidence.',
        'Cross-reference with at least two independent sources.',
      ],
      readTimeMinutes: 5,
      difficulty: 'Intermediate',
      icon: Icons.policy_rounded,
    ),
    FeaturedTopic(
      id: 'topic-headline-context',
      categoryId: 'media',
      categoryLabel: 'Media Literacy',
      title: 'Beyond the Headline Context',
      summary:
          'Recognize sensational framing, selective statistics, and outdated screenshots circulating online.',
      takeaways: [
        'Read past the headline to verify quotes and numbers.',
        'Reverse-check dates when images or charts look familiar.',
        'Watch for percentages presented without sample sizes.',
      ],
      readTimeMinutes: 4,
      difficulty: 'Beginner',
      icon: Icons.article_rounded,
    ),
    FeaturedTopic(
      id: 'topic-citation-trail',
      categoryId: 'research',
      categoryLabel: 'Research Skills',
      title: 'Building a Reliable Citation Trail',
      summary:
          'Keep organized notes linking every key fact to its exact document, page number, and access date.',
      takeaways: [
        'Record the document title, issuer, and publication date.',
        'Save direct section or page references for quick checks.',
        'Flag unverified claims clearly until confirmed.',
      ],
      readTimeMinutes: 7,
      difficulty: 'Advanced',
      icon: Icons.bookmark_added_rounded,
    ),
  ];

  static const List<DailyTip> dailyTips = [
    DailyTip(
      title: 'Check the Date First',
      message:
          'Before acting on any chart, announcement, or statistic, confirm when it was originally published and whether an updated version exists.',
      tag: 'Daily Tip',
    ),
    DailyTip(
      title: 'Follow the Citation Back',
      message:
          'When an article says "a report found," click through to the original report to verify the wording, sample size, and full context.',
      tag: 'Verification',
    ),
    DailyTip(
      title: 'Cross-Check Two Sources',
      message:
          'Independent confirmation from two credible sources reduces the risk of repeating misquoted figures or incomplete summaries.',
      tag: 'Reliability',
    ),
  ];
}
