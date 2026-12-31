import 'package:flutter/material.dart';

class LearningCategory {
  const LearningCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.topicCount,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final int topicCount;
}

class TopicExample {
  const TopicExample({
    required this.title,
    required this.scenario,
    required this.note,
    required this.isReliable,
  });

  final String title;
  final String scenario;
  final String note;
  final bool isReliable;
}

class FeaturedTopic {
  const FeaturedTopic({
    required this.id,
    required this.categoryId,
    required this.categoryLabel,
    required this.title,
    required this.summary,
    required this.explanation,
    required this.importantPoints,
    required this.examples,
    required this.steps,
    required this.takeaways,
    required this.readTimeMinutes,
    required this.difficulty,
    required this.icon,
  });

  final String id;
  final String categoryId;
  final String categoryLabel;
  final String title;
  final String summary;
  final String explanation;
  final List<String> importantPoints;
  final List<TopicExample> examples;
  final List<String> steps;
  final List<String> takeaways;
  final int readTimeMinutes;
  final String difficulty;
  final IconData icon;
}

class DailyTip {
  const DailyTip({
    required this.title,
    required this.message,
    required this.tag,
  });

  final String title;
  final String message;
  final String tag;
}
