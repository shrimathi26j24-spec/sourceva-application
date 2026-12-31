import 'package:flutter/material.dart';

class NavTab {
  NavTab._();

  static const int home = 0;
  static const int learn = 1;
  static const int quiz = 2;
  static const int references = 3;
  static const int profile = 4;
}

class QuizQuestionItem {
  const QuizQuestionItem({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class ReferenceGuide {
  const ReferenceGuide({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required this.checklist,
    required this.icon,
  });

  final String id;
  final String title;
  final String category;
  final String summary;
  final List<String> checklist;
  final IconData icon;
}

class NavigationData {
  NavigationData._();

  static const List<QuizQuestionItem> starterQuiz = [
    QuizQuestionItem(
      question: 'Which source is typically the most reliable starting point?',
      options: [
        'An unattributed social media screenshot',
        'The original official report or primary dataset',
        'A viral headline with no cited links',
      ],
      correctIndex: 1,
      explanation:
          'Primary documents and official datasets let you inspect the exact wording, dates, and numbers directly.',
    ),
    QuizQuestionItem(
      question: 'What should you check first when reading a published chart?',
      options: [
        'Publication date, units, and source credit',
        'How many times it was reposted',
        'Whether the colors look bold',
      ],
      correctIndex: 0,
      explanation:
          'Checking dates, units, and source attribution confirms the chart is current and accurately labeled.',
    ),
    QuizQuestionItem(
      question: 'Why cross-check a claim across independent sources?',
      options: [
        'To make the article longer',
        'To confirm the claim holds up with separate evidence',
        'To avoid reading the original document',
      ],
      correctIndex: 1,
      explanation:
          'Independent corroboration lowers the chance of relying on misquoted statistics or incomplete context.',
    ),
  ];

  static const List<ReferenceGuide> referenceGuides = [
    ReferenceGuide(
      id: 'ref-source-checklist',
      title: '5-Step Source Reliability Checklist',
      category: 'Verification',
      summary:
          'Quick evaluation routine to inspect author identity, date, citations, evidence quality, and independent corroboration.',
      checklist: [
        'Who published this and are they accountable?',
        'When was it last updated or revised?',
        'Does it link to original records or data?',
        'Are quotes and numbers shown in full context?',
        'Do independent credible sources agree?',
      ],
      icon: Icons.fact_check_rounded,
    ),
    ReferenceGuide(
      id: 'ref-public-records',
      title: 'Official Public Records Guide',
      category: 'Public Info',
      summary:
          'How to locate official notices, civic budgets, open data tables, and archived government documents.',
      checklist: [
        'Verify the official domain and issuing department.',
        'Check document reference numbers and effective dates.',
        'Download raw CSV or PDF records when available.',
      ],
      icon: Icons.account_balance_rounded,
    ),
    ReferenceGuide(
      id: 'ref-data-reading',
      title: 'Reading Statistics & Charts Safely',
      category: 'Data Literacy',
      summary:
          'Spot truncated axes, missing baselines, percentage-point confusion, and outdated datasets.',
      checklist: [
        'Confirm y-axis scale starts cleanly or is labeled.',
        'Distinguish percentage change from percentage points.',
        'Check sample size and geographic scope.',
      ],
      icon: Icons.bar_chart_rounded,
    ),
    ReferenceGuide(
      id: 'ref-citation-notes',
      title: 'Keeping a Clean Citation Log',
      category: 'Research',
      summary:
          'Simple offline structure for recording source titles, issuing bodies, access dates, and verified excerpts.',
      checklist: [
        'Save the full document title and publisher.',
        'Record the exact page or table section.',
        'Note the date you accessed and verified the record.',
      ],
      icon: Icons.bookmark_added_rounded,
    ),
  ];
}
