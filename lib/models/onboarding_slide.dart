import 'package:flutter/material.dart';

/// Immutable data model representing one onboarding slide.
class OnboardingSlide {
  const OnboardingSlide({
    required this.badgeLabel,
    required this.title,
    required this.description,
    required this.icon,
    required this.accentIcon,
    required this.highlights,
  });

  final String badgeLabel;
  final String title;
  final String description;
  final IconData icon;
  final IconData accentIcon;
  final List<String> highlights;
}
