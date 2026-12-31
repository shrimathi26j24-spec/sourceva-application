/// Represents a single completed quiz attempt stored locally.
class QuizAttempt {
  const QuizAttempt({
    this.id,
    required this.category,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.scorePercent,
    required this.completedAt,
  });

  final int? id;
  final String category;
  final int totalQuestions;
  final int correctAnswers;
  final double scorePercent;
  final DateTime completedAt;

  factory QuizAttempt.fromCounts({
    int? id,
    required String category,
    required int totalQuestions,
    required int correctAnswers,
    DateTime? completedAt,
  }) {
    final percent = totalQuestions <= 0
        ? 0.0
        : (correctAnswers / totalQuestions) * 100.0;
    return QuizAttempt(
      id: id,
      category: category,
      totalQuestions: totalQuestions,
      correctAnswers: correctAnswers,
      scorePercent: percent,
      completedAt: completedAt ?? DateTime.now(),
    );
  }

  factory QuizAttempt.fromMap(Map<String, Object?> map) {
    final total = (map['total_questions'] as int?) ?? 0;
    final correct = (map['correct_answers'] as int?) ?? 0;
    final rawPercent = map['score_percent'];
    final percent = rawPercent is num
        ? rawPercent.toDouble()
        : (total <= 0 ? 0.0 : (correct / total) * 100.0);

    return QuizAttempt(
      id: map['id'] as int?,
      category: map['category'] as String? ?? 'All Categories',
      totalQuestions: total,
      correctAnswers: correct,
      scorePercent: percent,
      completedAt: DateTime.tryParse(map['completed_at'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, Object?> toMap() {
    return {
      if (id != null) 'id': id,
      'category': category,
      'total_questions': totalQuestions,
      'correct_answers': correctAnswers,
      'score_percent': scorePercent,
      'completed_at': completedAt.toIso8601String(),
    };
  }
}

/// Aggregated quiz performance metrics calculated from saved attempts.
class QuizProgressStats {
  const QuizProgressStats({
    required this.completedQuizzes,
    required this.totalQuestionsAnswered,
    required this.totalCorrectAnswers,
    required this.averageScorePercent,
    required this.bestScorePercent,
    required this.performanceLevel,
    required this.recentAttempts,
    this.persistedToDisk = true,
  });

  static const QuizProgressStats empty = QuizProgressStats(
    completedQuizzes: 0,
    totalQuestionsAnswered: 0,
    totalCorrectAnswers: 0,
    averageScorePercent: 0,
    bestScorePercent: 0,
    performanceLevel: 'Not started',
    recentAttempts: [],
  );

  final int completedQuizzes;
  final int totalQuestionsAnswered;
  final int totalCorrectAnswers;
  final int averageScorePercent;
  final int bestScorePercent;
  final String performanceLevel;
  final List<QuizAttempt> recentAttempts;
  final bool persistedToDisk;

  /// Computes accurate aggregate stats from a list of [attempts].
  /// Expects [attempts] ordered newest-first for [recentAttempts].
  factory QuizProgressStats.fromAttempts(
    List<QuizAttempt> attempts, {
    bool persistedToDisk = true,
  }) {
    if (attempts.isEmpty) {
      return QuizProgressStats(
        completedQuizzes: 0,
        totalQuestionsAnswered: 0,
        totalCorrectAnswers: 0,
        averageScorePercent: 0,
        bestScorePercent: 0,
        performanceLevel: 'Not started',
        recentAttempts: const [],
        persistedToDisk: persistedToDisk,
      );
    }

    var totalQuestions = 0;
    var totalCorrect = 0;
    var sumPercent = 0.0;
    var bestPercent = 0.0;

    for (final attempt in attempts) {
      totalQuestions += attempt.totalQuestions;
      totalCorrect += attempt.correctAnswers;
      sumPercent += attempt.scorePercent;
      if (attempt.scorePercent > bestPercent) {
        bestPercent = attempt.scorePercent;
      }
    }

    final avg = (sumPercent / attempts.length).round();
    final best = bestPercent.round();

    return QuizProgressStats(
      completedQuizzes: attempts.length,
      totalQuestionsAnswered: totalQuestions,
      totalCorrectAnswers: totalCorrect,
      averageScorePercent: avg,
      bestScorePercent: best,
      performanceLevel: _performanceForAverage(avg),
      recentAttempts: attempts.take(5).toList(),
      persistedToDisk: persistedToDisk,
    );
  }

  static String _performanceForAverage(int averagePercent) {
    if (averagePercent >= 90) {
      return 'Expert';
    }
    if (averagePercent >= 75) {
      return 'Strong';
    }
    if (averagePercent >= 50) {
      return 'Developing';
    }
    return 'Needs Review';
  }
}
