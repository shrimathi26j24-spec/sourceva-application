import 'package:flutter/material.dart';

import 'package:sourceva/models/dashboard_models.dart';

class DashboardData {
  DashboardData._();

  static const Set<String> initialCompletedTopicIds = {
    'topic-source-verification',
    'topic-open-data',
  };

  /// The 8 core Sourceva learning categories.
  /// Note: "Citizen Rights & RTI" completes the 8-category set alongside the
  /// 7 explicitly named categories.
  static const List<LearningCategory> learningCategories = [
    LearningCategory(
      id: 'public-info-sources',
      title: 'Public Information Sources',
      subtitle: 'Records & open portals',
      icon: Icons.public_rounded,
      topicCount: 1,
    ),
    LearningCategory(
      id: 'official-departments',
      title: 'Official Government Departments',
      subtitle: 'Ministries & agencies',
      icon: Icons.account_balance_rounded,
      topicCount: 1,
    ),
    LearningCategory(
      id: 'public-services',
      title: 'Public Services',
      subtitle: 'Citizen welfare portals',
      icon: Icons.support_agent_rounded,
      topicCount: 1,
    ),
    LearningCategory(
      id: 'reliable-info',
      title: 'Reliable Information',
      subtitle: 'Trusted evidence & data',
      icon: Icons.verified_rounded,
      topicCount: 1,
    ),
    LearningCategory(
      id: 'misinformation',
      title: 'Misinformation',
      subtitle: 'Hoaxes, bias & red flags',
      icon: Icons.warning_amber_rounded,
      topicCount: 1,
    ),
    LearningCategory(
      id: 'source-verification',
      title: 'Source Verification',
      subtitle: 'Cross-checks & citations',
      icon: Icons.verified_user_rounded,
      topicCount: 1,
    ),
    LearningCategory(
      id: 'gov-procedures',
      title: 'Government Procedures',
      subtitle: 'Forms & step-by-step guides',
      icon: Icons.assignment_rounded,
      topicCount: 1,
    ),
    LearningCategory(
      id: 'citizen-rights',
      title: 'Citizen Rights & RTI',
      subtitle: 'Transparency & access',
      icon: Icons.gavel_rounded,
      topicCount: 1,
    ),
  ];

  /// Category filter list with "All Topics" prepended for Home & Learn screens.
  static const List<LearningCategory> categories = [
    LearningCategory(
      id: 'all',
      title: 'All Topics',
      subtitle: 'Browse all 8 categories',
      icon: Icons.grid_view_rounded,
      topicCount: 8,
    ),
    ...learningCategories,
  ];

  static const List<FeaturedTopic> featuredTopics = [
    FeaturedTopic(
      id: 'topic-open-data',
      categoryId: 'public-info-sources',
      categoryLabel: 'Public Information Sources',
      title: 'Navigating Open Data Portals',
      summary:
          'Locate official datasets, read metadata definitions, and understand published public records accurately.',
      takeaways: [
        'Prefer official government portals and published source PDFs.',
        'Check update frequency, units, and geographic coverage.',
        'Verify whether figures are provisional estimates or final totals.',
      ],
      readTimeMinutes: 5,
      difficulty: 'Beginner',
      icon: Icons.dataset_rounded,
    ),
    FeaturedTopic(
      id: 'topic-official-departments',
      categoryId: 'official-departments',
      categoryLabel: 'Official Government Departments',
      title: 'Finding the Right Department Portal',
      summary:
          'Distinguish official ministry websites, regulatory bodies, and local civic offices from lookalike third-party pages.',
      takeaways: [
        'Check verified government domains and official contact directories.',
        'Match circulars with the department responsible for the subject.',
        'Bookmark official press-release and notification indexes.',
      ],
      readTimeMinutes: 4,
      difficulty: 'Beginner',
      icon: Icons.account_balance_rounded,
    ),
    FeaturedTopic(
      id: 'topic-public-services',
      categoryId: 'public-services',
      categoryLabel: 'Public Services',
      title: 'Accessing Verified Public Services',
      summary:
          'Review eligibility details, service timelines, official fees, and grievance channels before applying online.',
      takeaways: [
        'Check published fee schedules directly on official service portals.',
        'Keep reference numbers and acknowledgement slips after submitting.',
        'Use listed citizen helplines or escalation desks for delays.',
      ],
      readTimeMinutes: 5,
      difficulty: 'Beginner',
      icon: Icons.support_agent_rounded,
    ),
    FeaturedTopic(
      id: 'topic-reliable-info',
      categoryId: 'reliable-info',
      categoryLabel: 'Reliable Information',
      title: 'Identifying Reliable Information',
      summary:
          'Recognize transparent authorship, cited datasets, clear methodology, and up-to-date publication details.',
      takeaways: [
        'Reliable reports state who authored them and when they were updated.',
        'Look for traceable evidence rather than vague anonymous claims.',
        'Separate confirmed facts from opinions or commentary.',
      ],
      readTimeMinutes: 4,
      difficulty: 'Beginner',
      icon: Icons.verified_rounded,
    ),
    FeaturedTopic(
      id: 'topic-misinformation',
      categoryId: 'misinformation',
      categoryLabel: 'Misinformation',
      title: 'Spotting Misinformation Red Flags',
      summary:
          'Catch sensational headlines, cropped screenshots, recycled photos, and misleading statistics before sharing.',
      takeaways: [
        'Be cautious of urgent forward-this-now messages without links.',
        'Check dates on viral images, quotes, and video clips.',
        'Look for missing sample sizes or manipulated chart scales.',
      ],
      readTimeMinutes: 5,
      difficulty: 'Intermediate',
      icon: Icons.warning_amber_rounded,
    ),
    FeaturedTopic(
      id: 'topic-source-verification',
      categoryId: 'source-verification',
      categoryLabel: 'Source Verification',
      title: 'Cross-Checking Sources Step by Step',
      summary:
          'Trace claims back to their primary record and corroborate facts across independent, accountable sources.',
      takeaways: [
        'Primary sources contain firsthand evidence or original data.',
        'Cross-reference key numbers across two independent credible sources.',
        'Keep a short citation log with document titles and access dates.',
      ],
      readTimeMinutes: 6,
      difficulty: 'Intermediate',
      icon: Icons.verified_user_rounded,
    ),
    FeaturedTopic(
      id: 'topic-gov-procedures',
      categoryId: 'gov-procedures',
      categoryLabel: 'Government Procedures',
      title: 'Understanding Government Procedures',
      summary:
          'Follow official application checklists, required documents, verification stages, and approval timelines.',
      takeaways: [
        'Download the latest official form version before filling details.',
        'Verify accepted ID and supporting document formats in advance.',
        'Track status strictly through the official acknowledgement portal.',
      ],
      readTimeMinutes: 6,
      difficulty: 'Intermediate',
      icon: Icons.assignment_rounded,
    ),
    FeaturedTopic(
      id: 'topic-citizen-rights',
      categoryId: 'citizen-rights',
      categoryLabel: 'Citizen Rights & RTI',
      title: 'Using Right to Information & Open Records',
      summary:
          'Learn how citizens formally request public records, track response windows, and use official appeal channels.',
      takeaways: [
        'Write concise, specific questions pointing to exact records or dates.',
        'Note the statutory response timeline after filing a request.',
        'Save copies of applications, receipts, and official replies.',
      ],
      readTimeMinutes: 7,
      difficulty: 'Advanced',
      icon: Icons.gavel_rounded,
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
