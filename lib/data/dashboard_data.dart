import 'package:flutter/material.dart';

import 'package:sourceva/models/dashboard_models.dart';

class DashboardData {
  DashboardData._();

  static const Set<String> initialCompletedTopicIds = {
    'topic-source-verification',
    'topic-open-data',
  };

  static const Set<String> initialBookmarkedTopicIds = {
    'topic-source-verification',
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
      explanation:
          'Open data portals are official online libraries where governments and public institutions publish structured facts—such as budgets, census tables, and service reports—so anyone can inspect and reuse them.',
      importantPoints: [
        'Official portals include clear publisher details and update dates.',
        'Metadata explains what each column, unit, and symbol means.',
        'Provisional figures may be revised once final audits are released.',
        'Raw CSV or PDF records are more accurate than cropped screenshots.',
      ],
      examples: [
        TopicExample(
          title: 'Verified District Budget Table',
          scenario:
              'A CSV downloaded from the official city finance portal listing year, department, unit (USD), and last-updated date.',
          note: 'Clear ownership, structured format, and verifiable metadata.',
          isReliable: true,
        ),
        TopicExample(
          title: 'Undated Social Media Chart',
          scenario:
              'A blurry image claiming spending doubled without showing the year, currency unit, or issuing department.',
          note: 'Missing context makes it impossible to verify accuracy.',
          isReliable: false,
        ),
      ],
      steps: [
        'Search using the official government portal or verified institutional domain.',
        'Open the dataset description and read update frequency and definitions.',
        'Download the latest original file rather than relying on reposted images.',
        'Note the source title, publication date, and record ID in your notes.',
      ],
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
      explanation:
          'Every public policy, license, or benefit is handled by a specific department. Going directly to the responsible agency ensures you read authentic rules rather than outdated blogs or paid middleman sites.',
      importantPoints: [
        'Check the domain carefully for official government suffixes.',
        'Look for a real physical address, contact desk, and department hierarchy.',
        'Third-party sites sometimes mirror forms while charging extra fees.',
        'Official circulars carry a reference number and authorized signatory.',
      ],
      examples: [
        TopicExample(
          title: 'Department Press Release Archive',
          scenario:
              'An official ministry website listing circular numbers, signing dates, and linked PDF notices.',
          note: 'Directly traceable to the responsible authority.',
          isReliable: true,
        ),
        TopicExample(
          title: 'Lookalike Form Website',
          scenario:
              'A privately registered website copying official colors and asking for a processing fee to download free forms.',
          note: 'Always verify the URL before entering personal details.',
          isReliable: false,
        ),
      ],
      steps: [
        'Identify which ministry, board, or municipal office oversees the topic.',
        'Check the website domain and contact directory to confirm authenticity.',
        'Locate the official circulars, notifications, or downloads section.',
        'Bookmark the verified portal for future reference.',
      ],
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
      explanation:
          'Public service portals publish citizen entitlements—like certificates, registrations, welfare schemes, and utility support—along with transparent rules for fees, processing times, and escalation desks.',
      importantPoints: [
        'Read the official eligibility criteria before starting an application.',
        'Check the published fee schedule—many information requests are free or low cost.',
        'Save your acknowledgement number immediately after submission.',
        'Official grievance portals let you escalate delays fairly.',
      ],
      examples: [
        TopicExample(
          title: 'Official Citizen Service Charter',
          scenario:
              'A service page listing exact documents, standard processing days, listed fees, and an escalation contact.',
          note: 'Transparent terms protect you from guesswork or overcharging.',
          isReliable: true,
        ),
        TopicExample(
          title: 'Anonymous Message About Free Grant',
          scenario:
              'A forwarded chat message urging urgent registration on a shortened link with no official department name.',
          note: 'Shortened links and urgency often hide phishing or scams.',
          isReliable: false,
        ),
      ],
      steps: [
        'Confirm eligibility and required documents on the official service page.',
        'Check official fees and expected turnaround time.',
        'Submit your application strictly through the verified portal.',
        'Store your receipt and track updates using your reference ID.',
      ],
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
      explanation:
          'Reliable information is transparent, verifiable, and grounded in evidence. You should be able to see who produced it, how they know it, when it was published, and how errors are corrected.',
      importantPoints: [
        'Named authors and accountable publishers build credibility.',
        'Evidence-backed claims cite reports, surveys, or primary documents.',
        'Neutral, measured language is usually more reliable than emotional hype.',
        'Clear correction policies show commitment to accuracy.',
      ],
      examples: [
        TopicExample(
          title: 'Cited Health or Civic Advisory',
          scenario:
              'A brief naming the expert panel, linking the underlying study, and listing the last medical review date.',
          note: 'Readers can inspect the evidence and judge currency directly.',
          isReliable: true,
        ),
        TopicExample(
          title: 'Vague "Experts Say" Post',
          scenario:
              'An opinion article claiming dramatic statistics without naming any expert, study, or date.',
          note: 'Unverifiable attribution weakens trustworthiness.',
          isReliable: false,
        ),
      ],
      steps: [
        'Check who wrote and published the information.',
        'Confirm the publication or last-reviewed date is current.',
        'Inspect whether claims link to primary evidence or official data.',
        'Check if facts are kept distinct from personal opinions.',
      ],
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
      explanation:
          'Misinformation spreads quickly when posts trigger strong emotions or skip context. Learning common red flags helps you pause, question suspicious claims, and avoid passing along inaccurate updates.',
      importantPoints: [
        'Emotional urgency ("share immediately!") is a frequent warning sign.',
        'Old photos and videos are often recycled during new events.',
        'Cropped screenshots remove dates, authors, and full context.',
        'Cherry-picked percentages can exaggerate minor changes.',
      ],
      examples: [
        TopicExample(
          title: 'Context-Checked Fact Alert',
          scenario:
              'A report showing both the original dated photo and the current official statement side by side.',
          note: 'Restoring missing context quickly clears up confusion.',
          isReliable: true,
        ),
        TopicExample(
          title: 'Viral Cropped Headline',
          scenario:
              'A screenshot showing only a bold title urging panic, with the website name and date cropped out.',
          note: 'Missing attribution stops readers from verifying the article.',
          isReliable: false,
        ),
      ],
      steps: [
        'Pause if a headline creates instant outrage, fear, or urgency.',
        'Search the exact quote or key phrase to find the original context.',
        'Check the original publication date of photos, charts, and videos.',
        'Verify whether credible independent outlets confirm the claim.',
      ],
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
      explanation:
          'Source verification means testing a claim before trusting or sharing it. By tracing statements back to their origin and checking independent records, you confirm whether the facts actually hold up.',
      importantPoints: [
        'Primary sources contain firsthand evidence, law text, or raw data.',
        'Two articles citing the same press release count as one source, not two.',
        'Compare exact wording, numbers, and caveats against the original.',
        'Record where you verified a fact so you can re-check later.',
      ],
      examples: [
        TopicExample(
          title: 'Independent Corroboration',
          scenario:
              'Confirming a policy announcement using the official gazette PDF plus two independent reporting desks.',
          note: 'Multiple accountable paths verify both wording and context.',
          isReliable: true,
        ),
        TopicExample(
          title: 'Circular Citation Loop',
          scenario:
              'Three blogs all repeating the same unverified statistic by linking back to one another.',
          note: 'Repetition does not equal independent verification.',
          isReliable: false,
        ),
      ],
      steps: [
        'Identify the core factual claim (number, date, rule, or quote).',
        'Trace the claim back to its earliest primary record or dataset.',
        'Check at least one independent, accountable source for confirmation.',
        'Save the citation, date accessed, and any caveats in your notes.',
      ],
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
      explanation:
          'Government procedures follow documented steps designed for fairness and record-keeping. Knowing the exact sequence—forms, attachments, verification, and tracking—prevents delays and rejected applications.',
      importantPoints: [
        'Always download the latest revision of an official form.',
        'Check accepted file formats, sizes, and attestation rules.',
        'Missing signatures or mismatched names cause most rejections.',
        'Track progress strictly through the official tracking ID.',
      ],
      examples: [
        TopicExample(
          title: 'Published Step-by-Step Checklist',
          scenario:
              'An official guide listing form number, required IDs, submission office, review stages, and expected days.',
          note: 'Clear procedure documentation avoids wasted trips and errors.',
          isReliable: true,
        ),
        TopicExample(
          title: 'Outdated Forum Advice',
          scenario:
              'A five-year-old comment thread recommending paper forms that were replaced by online verification.',
          note: 'Procedures change frequently—always verify current instructions.',
          isReliable: false,
        ),
      ],
      steps: [
        'Download the current official guideline and form version.',
        'Prepare every supporting document in the required format.',
        'Double-check names, dates, and reference numbers before submitting.',
        'Track your status with your acknowledgement ID until completion.',
      ],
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
      explanation:
          'Transparency laws allow citizens to request specific records held by public authorities. Clear, focused requests make it faster for information officers to locate and provide accurate documents.',
      importantPoints: [
        'Ask for existing records, data, or documents rather than hypothetical opinions.',
        'Be concise and specify dates, departments, or project names.',
        'Note the legal response deadline from the date of filing.',
        'Keep every receipt and copy if you later need to file an appeal.',
      ],
      examples: [
        TopicExample(
          title: 'Specific Public Record Request',
          scenario:
              'Asking for copies of inspection reports for Road Project X between January and June 2026.',
          note: 'Specific scope helps officers deliver the exact record quickly.',
          isReliable: true,
        ),
        TopicExample(
          title: 'Overly Broad Question',
          scenario:
              'Asking why a department did not perform better over the last decade without naming a record.',
          note: 'Vague questions often lead to delays or requests for clarification.',
          isReliable: false,
        ),
      ],
      steps: [
        'Identify the exact public authority holding the record you need.',
        'Write short, numbered points naming the record and date range.',
        'Submit through the official RTI/open-records portal or desk.',
        'Track the response deadline and file a timely appeal if unanswered.',
      ],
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
