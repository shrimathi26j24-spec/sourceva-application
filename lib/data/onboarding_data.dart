import 'package:flutter/material.dart';

import 'package:sourceva/models/onboarding_slide.dart';

class OnboardingData {
  OnboardingData._();

  static const List<OnboardingSlide> slides = [
    OnboardingSlide(
      badgeLabel: 'Find',
      title: 'Explore Public Information',
      description:
          'Discover official public records, open data, and reliable civic resources organized clearly so you can find what matters fast.',
      icon: Icons.public_rounded,
      accentIcon: Icons.search_rounded,
      highlights: [
        'Official records',
        'Open datasets',
        'Clear summaries',
      ],
    ),
    OnboardingSlide(
      badgeLabel: 'Verify',
      title: 'Check Source Reliability',
      description:
          'Evaluate credibility with confidence by comparing origins, checking publication dates, and recognizing trustworthy citations.',
      icon: Icons.verified_user_rounded,
      accentIcon: Icons.fact_check_rounded,
      highlights: [
        'Trust indicators',
        'Cross-checking',
        'Cited origins',
      ],
    ),
    OnboardingSlide(
      badgeLabel: 'Understand',
      title: 'Test Your Knowledge',
      description:
          'Practice reading critically with quick quizzes and real-world scenarios designed to sharpen your fact-checking skills.',
      icon: Icons.quiz_rounded,
      accentIcon: Icons.trending_up_rounded,
      highlights: [
        'Quick quizzes',
        'Instant feedback',
        'Skill progress',
      ],
    ),
  ];
}
