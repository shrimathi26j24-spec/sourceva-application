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
    required this.category,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String category;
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
      category: 'Public Information Sources',
      question: 'Which source is typically the most reliable starting point?',
      options: [
        'An unattributed social media screenshot',
        'The original official report or primary dataset',
        'A viral headline with no cited links',
        'An anonymous forum comment thread',
      ],
      correctIndex: 1,
      explanation:
          'Primary documents and official datasets let you inspect the exact wording, dates, and numbers directly.',
    ),
    QuizQuestionItem(
      category: 'Official Government Departments',
      question: 'Which website address pattern most likely belongs to an official government agency?',
      options: [
        'free-govt-scheme-apply.info',
        'education-gov-in.helpdesk.xyz',
        'portal.education.gov.in/notices',
        'bit.ly/gov-form-download',
      ],
      correctIndex: 2,
      explanation:
          'Read the domain right before the first "/". Authorized government domains end in official suffixes such as .gov or .gov.in.',
    ),
    QuizQuestionItem(
      category: 'Public Services',
      question: 'What should you always save right after submitting an online government application?',
      options: [
        'Your Application Reference Number (ARN) and fee receipt',
        'Only a screenshot of the home page banner',
        'A shortened chat link sent by a friend',
        'Nothing—departments always email reminders immediately',
      ],
      correctIndex: 0,
      explanation:
          'Keeping your ARN and official receipt lets you track status, prove payment, and escalate delays through grievance channels.',
    ),
    QuizQuestionItem(
      category: 'Reliable Information',
      question: 'What should you check first when reading a published chart or statistic?',
      options: [
        'How many times it was reposted online',
        'Whether the chart uses bright colors',
        'Publication date, units, and source credit',
        'Whether the headline sounds urgent',
      ],
      correctIndex: 2,
      explanation:
          'Checking dates, units, and source attribution confirms the chart is current and accurately labeled.',
    ),
    QuizQuestionItem(
      category: 'Misinformation',
      question: 'Which of the following is a common red flag of misinformation?',
      options: [
        'Links to signed primary documents',
        'Neutral language with clear revision dates',
        'Named authors and contact directories',
        'Cropped screenshots urging immediate forwarding',
      ],
      correctIndex: 3,
      explanation:
          'Cropped screenshots hide dates and attribution, while emotional urgency discourages readers from checking facts.',
    ),
    QuizQuestionItem(
      category: 'Source Verification',
      question: 'Why should you cross-check a claim across independent credible sources?',
      options: [
        'To make your notes take longer to write',
        'To confirm the claim holds up with separate evidence',
        'To avoid reading the original record',
        'Because repeating the same blog three times counts as proof',
      ],
      correctIndex: 1,
      explanation:
          'Independent corroboration lowers the chance of relying on misquoted statistics or incomplete context.',
    ),
    QuizQuestionItem(
      category: 'Government Procedures',
      question: 'If an application status shows "Action Required / Query Raised", what should you do?',
      options: [
        'Ignore it until the approval date passes',
        'Pay an extra fee on a third-party website',
        'Log in to the official portal and resolve the requested item',
        'Delete your acknowledgement slip and wait',
      ],
      correctIndex: 2,
      explanation:
          'A query usually means a document is blurry, expired, or missing details—respond promptly on the official portal only.',
    ),
    QuizQuestionItem(
      category: 'Citizen Rights & RTI',
      question: 'What makes a Right to Information (RTI) or open-records request effective?',
      options: [
        'Concise questions naming the exact record and date range',
        'Asking broad hypothetical opinions about the future',
        'Submitting no contact details or receipt records',
        'Using informal slang across several departments',
      ],
      correctIndex: 0,
      explanation:
          'Specific requests pointing to existing records and clear dates help officers locate and provide accurate documents faster.',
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
