import 'package:flutter/material.dart';

class DomainExample {
  const DomainExample({
    required this.url,
    required this.verdict,
    required this.reason,
    required this.isSafe,
  });

  final String url;
  final String verdict;
  final String reason;
  final bool isSafe;
}

class VerificationCheckGroup {
  const VerificationCheckGroup({
    required this.title,
    required this.summary,
    required this.checks,
    required this.icon,
  });

  final String title;
  final String summary;
  final List<String> checks;
  final IconData icon;
}

class ComparisonRowItem {
  const ComparisonRowItem({
    required this.aspect,
    required this.reliableSignal,
    required this.warningSignal,
  });

  final String aspect;
  final String reliableSignal;
  final String warningSignal;
}

class SourceVerificationGuideData {
  SourceVerificationGuideData._();

  static const String overviewText =
      'Before trusting, saving, or sharing any public claim, verify where it came from. Checking the domain, publisher, date, citations, and contact details takes less than a minute and protects you from outdated rules, lookalike sites, and misinformation.';

  static const List<String> domainChecks = [
    'Read the domain name strictly from right to left—focus on the part immediately before the first "/".',
    'Look for official suffixes such as .gov, .gov.in, .nic.in, or .edu for government and academic records.',
    'Watch out for extra hyphens, misspellings, or unofficial endings (.xyz, .info, .top) imitating official portals.',
    'Verify HTTPS is active—while HTTPS alone does not prove honesty, official portals require encrypted connections.',
  ];

  static const List<DomainExample> domainExamples = [
    DomainExample(
      url: 'portal.education.gov.in/notices',
      verdict: 'Official Pattern',
      reason: 'Ends in an authorized government suffix (.gov.in) under the real agency.',
      isSafe: true,
    ),
    DomainExample(
      url: 'education-gov-in.helpdesk.xyz',
      verdict: 'Suspicious Pattern',
      reason: 'The real domain is "helpdesk.xyz"; "education-gov-in" is only a misleading prefix.',
      isSafe: false,
    ),
    DomainExample(
      url: 'services.municipality.gov/forms',
      verdict: 'Official Pattern',
      reason: 'Uses the verified .gov top-level domain reserved for public authorities.',
      isSafe: true,
    ),
    DomainExample(
      url: 'free-govt-scheme-apply.info',
      verdict: 'Suspicious Pattern',
      reason: 'Uses urgency keywords and an unrestricted .info domain with no agency ownership.',
      isSafe: false,
    ),
  ];

  static const List<VerificationCheckGroup> coreChecks = [
    VerificationCheckGroup(
      title: 'Publisher Identification',
      summary: 'Confirm exactly who created and stands behind the content.',
      checks: [
        'Find the "About Us" or issuing department page to verify legal ownership.',
        'Check for named authors, editors, or authorized signatories on circulars.',
        'Be cautious of anonymous pages that hide who funds or operates the website.',
      ],
      icon: Icons.badge_rounded,
    ),
    VerificationCheckGroup(
      title: 'Publication Dates',
      summary: 'Make sure rules, figures, and notices are still current.',
      checks: [
        'Look for both the original publication date and the "Last Updated" date.',
        'Check whether a newer circular or policy amendment supersedes older advice.',
        'Treat undated screenshots, viral charts, or PDFs with extra skepticism.',
      ],
      icon: Icons.calendar_today_rounded,
    ),
    VerificationCheckGroup(
      title: 'Official References',
      summary: 'Trace claims directly to primary records and accountable data.',
      checks: [
        'Follow inline links to see if they open the original gazette, law, or dataset.',
        'Verify circular numbers, report IDs, and quoted figures match the source text.',
        'Avoid articles that rely only on vague phrases like "officials say" without proof.',
      ],
      icon: Icons.link_rounded,
    ),
    VerificationCheckGroup(
      title: 'Contact Information',
      summary: 'Authentic organizations remain reachable through formal channels.',
      checks: [
        'Check for an official street address, landline helpline, or department directory.',
        'Verify email addresses match the organization\'s domain rather than free personal accounts.',
        'Look for a published grievance desk, feedback email, or right-to-information officer.',
      ],
      icon: Icons.contact_phone_rounded,
    ),
  ];

  static const List<String> suspiciousWebsiteSigns = [
    'Urgent pop-ups, countdown timers, or "Apply within 2 hours or lose access" warnings.',
    'Requests for OTPs, banking PINs, or extra service fees via personal payment handles.',
    'Heavy spelling errors, broken navigation links, or low-resolution copied emblems.',
    'Missing privacy policy, missing contact page, or redirect loops to unrelated ads.',
    'Downloads disguised as unexpected APK or executable files instead of standard PDFs.',
  ];

  static const List<ComparisonRowItem> comparisonCriteria = [
    ComparisonRowItem(
      aspect: 'Domain & URL',
      reliableSignal: 'Official .gov / .nic / institutional domain over HTTPS',
      warningSignal: 'Lookalike prefixes, extra hyphens, or shortened links',
    ),
    ComparisonRowItem(
      aspect: 'Ownership',
      reliableSignal: 'Named department, author, or accountable publisher',
      warningSignal: 'Anonymous account or hidden "About" details',
    ),
    ComparisonRowItem(
      aspect: 'Timeliness',
      reliableSignal: 'Clear publish date, effective date, and revision log',
      warningSignal: 'No date shown, or recycled old news framed as new',
    ),
    ComparisonRowItem(
      aspect: 'Evidence',
      reliableSignal: 'Links to raw datasets, signed PDFs, or primary laws',
      warningSignal: 'Circular links to blogs or unverified screenshots',
    ),
    ComparisonRowItem(
      aspect: 'Tone & Design',
      reliableSignal: 'Neutral, factual language with transparent rules',
      warningSignal: 'All-caps hype, fear-based claims, or urgent share prompts',
    ),
  ];

  static const List<String> comparisonSteps = [
    'Write down the exact claim (number, fee, deadline, or eligibility rule).',
    'Open at least two independent, credible sources—starting with the official authority.',
    'Compare dates, figures, and scope side by side to spot omissions or outdated wording.',
    'If sources disagree, prioritize the most recent signed official record or primary dataset.',
  ];
}
