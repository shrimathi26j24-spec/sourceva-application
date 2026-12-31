import 'package:flutter/material.dart';

class GuideCardItem {
  const GuideCardItem({
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final IconData icon;
}

class SourceComparison {
  const SourceComparison({
    required this.label,
    required this.isOfficial,
    required this.summary,
    required this.points,
    required this.examples,
  });

  final String label;
  final bool isOfficial;
  final String summary;
  final List<String> points;
  final String examples;
}

class PublicInfoGuideData {
  PublicInfoGuideData._();

  static const String overviewText =
      'Public information sources are records, notices, datasets, and announcements created for open access by citizens. They help people understand laws, public budgets, community services, health advisories, and everyday civic decisions using verifiable facts.';

  static const List<GuideCardItem> sourceTypes = [
    GuideCardItem(
      title: 'Primary Official Records',
      description:
          'Gazettes, laws, court judgments, policy notifications, and signed circulars published directly by authorities.',
      icon: Icons.gavel_rounded,
    ),
    GuideCardItem(
      title: 'Open Data & Statistics',
      description:
          'Structured census tables, municipal budgets, weather logs, and public datasets released for open inspection.',
      icon: Icons.dataset_rounded,
    ),
    GuideCardItem(
      title: 'Public Notices & Advisories',
      description:
          'Time-sensitive alerts covering health guidance, utility schedules, traffic rules, and emergency updates.',
      icon: Icons.campaign_rounded,
    ),
    GuideCardItem(
      title: 'Institutional Reports',
      description:
          'Annual performance reviews, audit findings, and research briefs issued by recognized public bodies.',
      icon: Icons.assessment_rounded,
    ),
  ];

  static const List<SourceComparison> sourceComparisons = [
    SourceComparison(
      label: 'Official Sources',
      isOfficial: true,
      summary:
          'Published directly by authorized government bodies, statutory institutions, or verified public agencies.',
      points: [
        'Accountable publisher with clear contact details.',
        'Traceable document numbers, release dates, and revisions.',
        'Legally recognized for procedures, fees, and eligibility.',
      ],
      examples: 'Government portals, gazettes, ministry press releases, official statistical bureaus.',
    ),
    SourceComparison(
      label: 'Unofficial Sources',
      isOfficial: false,
      summary:
          'Created by third-party websites, blogs, forums, or forwarded social posts without formal authority.',
      points: [
        'Useful only as leads until confirmed with an official record.',
        'May contain outdated rules, opinions, or missing context.',
        'Never rely on them for payments, personal IDs, or legal deadlines.',
      ],
      examples: 'Forwarded chat messages, anonymous videos, unverified blogs, copied form sites.',
    ),
  ];

  static const List<String> governmentWebsiteChecks = [
    'Verify the official domain suffix (for example, .gov, .gov.in, or .nic.in).',
    'Confirm a valid HTTPS connection before downloading forms or signing in.',
    'Look for department ownership, physical address, and helpline listings.',
    'Check publication dates and circular numbers on every notice or PDF.',
    'Watch out for extra "processing fees" or urgent pop-ups on lookalike sites.',
  ];

  static const List<GuideCardItem> servicePortalUses = [
    GuideCardItem(
      title: 'Certificates & IDs',
      description:
          'Apply for, renew, or verify birth, income, residence, and civic certificates online.',
      icon: Icons.badge_rounded,
    ),
    GuideCardItem(
      title: 'Welfare & Schemes',
      description:
          'Check eligibility rules, required documents, and official application windows directly.',
      icon: Icons.volunteer_activism_rounded,
    ),
    GuideCardItem(
      title: 'Payments & Records',
      description:
          'Review transparent fee schedules, tax portals, utility bills, and downloadable receipts.',
      icon: Icons.receipt_long_rounded,
    ),
    GuideCardItem(
      title: 'Tracking & Grievances',
      description:
          'Monitor application status with your reference ID and file escalations for delays.',
      icon: Icons.support_agent_rounded,
    ),
  ];

  static const List<GuideCardItem> importancePoints = [
    GuideCardItem(
      title: 'Informed Decisions',
      description:
          'Accurate facts help citizens choose the right services, deadlines, and civic actions.',
      icon: Icons.lightbulb_rounded,
    ),
    GuideCardItem(
      title: 'Transparency',
      description:
          'Open records show how public funds are allocated and how decisions are made.',
      icon: Icons.visibility_rounded,
    ),
    GuideCardItem(
      title: 'Stops Misinformation',
      description:
          'Checking primary sources quickly separates verified updates from rumors or scams.',
      icon: Icons.shield_rounded,
    ),
    GuideCardItem(
      title: 'Fair Access',
      description:
          'Clear public guides ensure everyone sees the same rules, fees, and entitlements.',
      icon: Icons.balance_rounded,
    ),
  ];
}
