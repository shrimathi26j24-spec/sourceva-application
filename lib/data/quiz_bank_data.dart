import 'dart:math';

import 'package:sourceva/data/navigation_data.dart';

/// Full Sourceva MCQ bank: 32 educational questions (4 per category across
/// all 8 learning categories), with question and option randomization helpers.
class QuizBankData {
  QuizBankData._();

  static const String allCategories = 'All Categories';

  static const List<String> categoryNames = [
    'Public Information Sources',
    'Official Government Departments',
    'Public Services',
    'Reliable Information',
    'Misinformation',
    'Source Verification',
    'Government Procedures',
    'Citizen Rights & RTI',
  ];

  static const List<QuizQuestionItem> questions = [
    // 1. Public Information Sources (4)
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
      category: 'Public Information Sources',
      question: 'What is the main purpose of metadata inside an open data portal?',
      options: [
        'To add decorative colors to spreadsheets',
        'To hide how figures were collected',
        'To explain column definitions, units, and update dates',
        'To replace the official dataset completely',
      ],
      correctIndex: 2,
      explanation:
          'Metadata tells you what each column measures, which units are used, and when the dataset was last updated.',
    ),
    QuizQuestionItem(
      category: 'Public Information Sources',
      question: 'Which file type preserves raw public numbers best for direct inspection?',
      options: [
        'Structured CSV or official published PDF',
        'A cropped mobile screenshot of a chart',
        'A meme summarizing a press conference',
        'A voice note forwarded in a group chat',
      ],
      correctIndex: 0,
      explanation:
          'Structured CSV files and official PDFs preserve complete tables, footnotes, and issuing details.',
    ),
    QuizQuestionItem(
      category: 'Public Information Sources',
      question: 'When a published dataset is marked "Provisional", what does that mean?',
      options: [
        'The numbers are guaranteed permanent forever',
        'The figures are early estimates that may be updated later',
        'The dataset is unofficial spam',
        'The file cannot be cited in notes',
      ],
      correctIndex: 1,
      explanation:
          'Provisional figures are preliminary releases and are often revised once final audits are completed.',
    ),

    // 2. Official Government Departments (4)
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
      category: 'Official Government Departments',
      question: 'Which detail helps confirm an official circular is authentic?',
      options: [
        'A flashy pop-up demanding immediate clicks',
        'A reference number, issuing date, and authorized signatory',
        'An urgent warning to forward to 10 contacts',
        'No department logo, contact desk, or page number',
      ],
      correctIndex: 1,
      explanation:
          'Official circulars carry traceable reference numbers, release dates, and accountable departmental sign-off.',
    ),
    QuizQuestionItem(
      category: 'Official Government Departments',
      question: 'Which department typically handles birth and death certificate registration?',
      options: [
        'Municipal corporation or local civil registrar',
        'Private courier delivery agency',
        'Social media customer support desk',
        'Commercial advertising board',
      ],
      correctIndex: 0,
      explanation:
          'Local municipal bodies and civil registration offices maintain official vital-event records.',
    ),
    QuizQuestionItem(
      category: 'Official Government Departments',
      question: 'Why should you avoid downloading free government forms from paid middleman websites?',
      options: [
        'Official forms are intentionally hidden from citizens',
        'Lookalike sites may charge extra fees or host outdated forms',
        'PDFs only open on paid websites',
        'Middleman websites always process approvals faster',
      ],
      correctIndex: 1,
      explanation:
          'Third-party lookalike pages often mirror free public forms while charging unnecessary fees or collecting personal data.',
    ),

    // 3. Public Services (4)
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
      category: 'Public Services',
      question: 'Where should you verify the official fee for a public certificate or license?',
      options: [
        'On an anonymous comment thread',
        'On a forwarded chat message',
        'On the responsible department\'s official service charter or portal',
        'On an unrelated shopping site',
      ],
      correctIndex: 2,
      explanation:
          'Published service charters on official portals state exact statutory fees and processing timelines.',
    ),
    QuizQuestionItem(
      category: 'Public Services',
      question: 'What is the safest way to handle a delayed public service application?',
      options: [
        'Send OTP codes to someone offering fast approval online',
        'Use the official grievance redressal or citizen helpline desk',
        'Submit duplicate fake applications under different names',
        'Pay extra money through a personal UPI or chat link',
      ],
      correctIndex: 1,
      explanation:
          'Official grievance desks and helplines create a traceable ticket tied to your reference number.',
    ),
    QuizQuestionItem(
      category: 'Public Services',
      question: 'A message says "Urgent free grant—enter bank PIN now on this short link." What is it likely?',
      options: [
        'A normal citizen service notice',
        'A verified scholarship deadline',
        'A phishing or scam attempt',
        'An official municipal poll',
      ],
      correctIndex: 2,
      explanation:
          'Real public services never ask for banking PINs or OTPs over shortened links or urgent forwarded messages.',
    ),

    // 4. Reliable Information (4)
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
      category: 'Reliable Information',
      question: 'Which characteristic best signals a reliable public report?',
      options: [
        'Anonymous authorship and emotional slogans',
        'Named publisher, clear methodology, and traceable citations',
        'No publication date and broken links',
        'Exaggerated promises without supporting evidence',
      ],
      correctIndex: 1,
      explanation:
          'Transparent authorship, explained methods, and verifiable citations let readers evaluate trustworthiness.',
    ),
    QuizQuestionItem(
      category: 'Reliable Information',
      question: 'Why does a clear correction policy increase trust in a publisher?',
      options: [
        'It proves mistakes are never made',
        'It shows accountability when factual errors are discovered',
        'It lets authors remove dates from articles',
        'It hides past claims from readers',
      ],
      correctIndex: 1,
      explanation:
          'Credible publishers openly update errors rather than silently leaving inaccurate facts online.',
    ),
    QuizQuestionItem(
      category: 'Reliable Information',
      question: 'What is the difference between a verified fact and an opinion?',
      options: [
        'Facts are louder than opinions',
        'Opinions always include numbers',
        'Facts can be independently checked against evidence, while opinions reflect judgments',
        'There is no difference if it appears online',
      ],
      correctIndex: 2,
      explanation:
          'Separating testable factual claims from commentary helps you judge information objectively.',
    ),

    // 5. Misinformation (4)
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
      category: 'Misinformation',
      question: 'How can an old photo become misleading during a current news event?',
      options: [
        'By being recycled without its original date or location',
        'By being stored in a library archive',
        'By including full photographer credit',
        'By showing a clear calendar timestamp',
      ],
      correctIndex: 0,
      explanation:
          'Real photos from earlier years are frequently reposted out of context to trigger confusion during new events.',
    ),
    QuizQuestionItem(
      category: 'Misinformation',
      question: 'Why should you inspect the y-axis scale on a bar or line chart?',
      options: [
        'A truncated axis can exaggerate small differences visually',
        'All charts without colors are fake',
        'Y-axis labels only matter for weather reports',
        'Larger fonts make statistics more accurate',
      ],
      correctIndex: 0,
      explanation:
          'Cutting off the bottom of a chart axis can make a tiny percentage change look like a dramatic spike.',
    ),
    QuizQuestionItem(
      category: 'Misinformation',
      question: 'A post states "Cases jumped 100%!" with no baseline numbers. What is missing?',
      options: [
        'Emoji reactions and hashtags',
        'The starting count and sample size',
        'A darker background color',
        'More capital letters in the title',
      ],
      correctIndex: 1,
      explanation:
          'A jump from 1 to 2 is technically 100%, so percentages always need underlying totals and sample sizes.',
    ),

    // 6. Source Verification (4)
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
      category: 'Source Verification',
      question: 'What is a "circular citation loop"?',
      options: [
        'Two official agencies publishing audited data',
        'Several blogs repeating one unverified claim by citing each other',
        'A table of contents linking to chapters',
        'A bookmark list saved offline',
      ],
      correctIndex: 1,
      explanation:
          'Repeating an unverified claim across multiple blogs does not create independent evidence.',
    ),
    QuizQuestionItem(
      category: 'Source Verification',
      question: 'In the URL "https://services.gov-help.example.com/form", what is the true registered domain?',
      options: [
        'services.gov',
        'gov-help',
        'example.com',
        'form',
      ],
      correctIndex: 2,
      explanation:
          'Everything before the real registered domain (example.com) is just a subdomain created by the site owner.',
    ),
    QuizQuestionItem(
      category: 'Source Verification',
      question: 'Does Sourceva\'s verification checklist automatically scan or certify websites?',
      options: [
        'Yes, it runs a live government server scan',
        'Yes, it guarantees every URL is safe',
        'No, it is a manual self-check saved locally on your device',
        'Only when shared on social media',
      ],
      correctIndex: 2,
      explanation:
          'Sourceva helps you review sources systematically by hand and stores your progress locally without claiming automated verification.',
    ),

    // 7. Government Procedures (4)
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
      category: 'Government Procedures',
      question: 'Which preparation step prevents the most common application rejections?',
      options: [
        'Skipping eligibility rules to submit faster',
        'Checking name spelling, dates, and accepted file formats before uploading',
        'Using five-year-old paper instructions from a forum',
        'Uploading dark, cropped photos of documents',
      ],
      correctIndex: 1,
      explanation:
          'Mismatched details, blurry scans, and wrong file formats are among the most frequent causes of delays or rejections.',
    ),
    QuizQuestionItem(
      category: 'Government Procedures',
      question: 'Which document group typically proves a citizen\'s current residential address?',
      options: [
        'A movie ticket stub',
        'A recent utility bill or registered rental agreement',
        'A blank notebook page',
        'An undated social media profile screenshot',
      ],
      correctIndex: 1,
      explanation:
          'Official portals commonly accept recent utility bills, registered leases, or bank statements showing current address.',
    ),
    QuizQuestionItem(
      category: 'Government Procedures',
      question: 'When your status changes to "Approved & Issued", what is a smart final step?',
      options: [
        'Download the signed copy and check all personal details for spelling accuracy',
        'Delete the PDF immediately without backing it up',
        'Share your application password publicly',
        'Stop saving reference numbers forever',
      ],
      correctIndex: 0,
      explanation:
          'Inspecting your issued certificate right away lets you request corrections quickly if any name or date is misspelled.',
    ),

    // 8. Citizen Rights & RTI (4)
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
    QuizQuestionItem(
      category: 'Citizen Rights & RTI',
      question: 'Which type of request can public authorities normally fulfill under transparency laws?',
      options: [
        'Predictions about next decade\'s private stock prices',
        'Copies of existing official inspection reports or public records',
        'Another citizen\'s confidential banking password',
        'Unrecorded verbal gossip from an office hallway',
      ],
      correctIndex: 1,
      explanation:
          'Open-records laws generally apply to existing documented public records rather than opinions or private secrets.',
    ),
    QuizQuestionItem(
      category: 'Citizen Rights & RTI',
      question: 'Why should you keep copies of your filed information request and postal/portal receipt?',
      options: [
        'To track the statutory response window and support an appeal if delayed',
        'Because receipts make internet browsers faster',
        'Only to print them as posters',
        'You should never save proof of filing',
      ],
      correctIndex: 0,
      explanation:
          'Your dated filing receipt establishes the official deadline if you later need to submit a first appeal.',
    ),
    QuizQuestionItem(
      category: 'Citizen Rights & RTI',
      question: 'If no reply arrives within the published legal timeline for an open-records request, what is the standard next step?',
      options: [
        'Give up permanently',
        'Post personal phone numbers of staff online',
        'File a formal appeal through the designated appellate authority',
        'Pay an unverified agent on a chat app',
      ],
      correctIndex: 2,
      explanation:
          'Transparency laws include structured appeal channels so overdue or incomplete responses can be formally reviewed.',
    ),
  ];

  /// Returns a quiz list optionally filtered by [category] and randomized
  /// (shuffling both question order and each question's 4 answer options).
  static List<QuizQuestionItem> buildQuiz({
    String category = allCategories,
    bool randomize = true,
    int? maxQuestions,
    Random? random,
  }) {
    final rng = random ?? Random();
    final filtered = category == allCategories
        ? List<QuizQuestionItem>.from(questions)
        : questions.where((q) => q.category == category).toList();

    if (randomize) {
      filtered.shuffle(rng);
    }

    final selected = maxQuestions != null && maxQuestions < filtered.length
        ? filtered.sublist(0, maxQuestions)
        : filtered;

    if (!randomize) {
      return selected;
    }

    return selected.map((question) => _shuffleOptions(question, rng)).toList();
  }

  static QuizQuestionItem _shuffleOptions(
    QuizQuestionItem question,
    Random rng,
  ) {
    final indices = List<int>.generate(question.options.length, (i) => i);
    indices.shuffle(rng);

    final shuffledOptions = [for (final i in indices) question.options[i]];
    final newCorrectIndex = indices.indexOf(question.correctIndex);

    return QuizQuestionItem(
      category: question.category,
      question: question.question,
      options: shuffledOptions,
      correctIndex: newCorrectIndex,
      explanation: question.explanation,
    );
  }
}
