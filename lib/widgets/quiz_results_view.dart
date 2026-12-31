import 'package:flutter/material.dart';

import 'package:sourceva/utils/app_colors.dart';

/// Displays quiz results with total questions, correct/incorrect counts,
/// score percentage, performance message, question review pills, retake
/// action, and home navigation button.
class QuizResultsView extends StatelessWidget {
  const QuizResultsView({
    super.key,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.onRetake,
    required this.onGoHome,
    this.questionResults = const {},
  });

  final int totalQuestions;
  final int correctAnswers;
  final VoidCallback onRetake;
  final VoidCallback onGoHome;
  final Map<int, bool> questionResults;

  int get _incorrectAnswers =>
      (totalQuestions - correctAnswers).clamp(0, totalQuestions);

  int get _percentage =>
      totalQuestions == 0 ? 0 : ((correctAnswers / totalQuestions) * 100).round();

  String get _performanceTitle {
    if (_percentage >= 90) {
      return 'Outstanding Accuracy!';
    }
    if (_percentage >= 75) {
      return 'Great Verification Skills!';
    }
    if (_percentage >= 50) {
      return 'Good Progress!';
    }
    return 'Keep Practicing!';
  }

  String get _performanceMessage {
    if (_percentage >= 90) {
      return 'You have a strong command of public information sources and verification checks.';
    }
    if (_percentage >= 75) {
      return 'Nice work! Review the missed questions to lock in even stronger verification habits.';
    }
    if (_percentage >= 50) {
      return 'You are building solid instincts. Revisit the Source Verification Guide and try another round.';
    }
    return 'Review the learning categories and checklists, then retake the quiz to boost your score.';
  }

  IconData get _performanceIcon {
    if (_percentage >= 75) {
      return Icons.emoji_events_rounded;
    }
    if (_percentage >= 50) {
      return Icons.thumb_up_rounded;
    }
    return Icons.school_rounded;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final progress = totalQuestions == 0 ? 0.0 : correctAnswers / totalQuestions;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Hero percentage + performance banner
        Container(
          padding: const EdgeInsets.all(26),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.darkGreen, AppColors.emeraldGreen],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [
              BoxShadow(
                color: Color(0x1F14532D),
                blurRadius: 18,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            children: [
              SizedBox(
                width: 112,
                height: 112,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 112,
                      height: 112,
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 9,
                        strokeCap: StrokeCap.round,
                        backgroundColor:
                            AppColors.white.withValues(alpha: 0.2),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.lightGreen,
                        ),
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _performanceIcon,
                          size: 24,
                          color: AppColors.lightGreen,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$_percentage%',
                          style: textTheme.headlineSmall?.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                _performanceTitle,
                textAlign: TextAlign.center,
                style: textTheme.headlineSmall?.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _performanceMessage,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.lightGreen.withValues(alpha: 0.92),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Total / Correct / Incorrect stat cards
        Row(
          children: [
            Expanded(
              child: _ResultStatCard(
                label: 'Total',
                value: '$totalQuestions',
                icon: Icons.quiz_rounded,
                backgroundColor: colorScheme.surface,
                accentColor: colorScheme.primary,
                borderColor: colorScheme.outlineVariant,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _ResultStatCard(
                label: 'Correct',
                value: '$correctAnswers',
                icon: Icons.check_circle_rounded,
                backgroundColor: isDark
                    ? AppColors.darkContainer
                    : AppColors.lightGreen.withValues(alpha: 0.65),
                accentColor: isDark ? AppColors.paleGreen : AppColors.darkGreen,
                borderColor: AppColors.success.withValues(alpha: 0.45),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _ResultStatCard(
                label: 'Incorrect',
                value: '$_incorrectAnswers',
                icon: Icons.cancel_rounded,
                backgroundColor: colorScheme.error.withValues(
                  alpha: isDark ? 0.18 : 0.08,
                ),
                accentColor: colorScheme.error,
                borderColor: colorScheme.error.withValues(alpha: 0.35),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Detailed score bar card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Score Summary',
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '$correctAnswers / $totalQuestions correct',
                      style: textTheme.labelMedium?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 10,
                    backgroundColor:
                        colorScheme.primaryContainer.withValues(alpha: 0.55),
                    valueColor:
                        AlwaysStoppedAnimation<Color>(colorScheme.primary),
                  ),
                ),
                if (questionResults.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(
                    'Question Breakdown',
                    style: textTheme.labelMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(totalQuestions, (index) {
                      final isCorrect = questionResults[index] == true;
                      return Container(
                        width: 32,
                        height: 32,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isCorrect
                              ? (isDark
                                  ? AppColors.darkContainer
                                  : AppColors.lightGreen)
                              : colorScheme.error.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: isCorrect
                                ? AppColors.success
                                : colorScheme.error,
                          ),
                        ),
                        child: Text(
                          '${index + 1}',
                          style: textTheme.labelSmall?.copyWith(
                            color: isCorrect
                                ? (isDark
                                    ? AppColors.paleGreen
                                    : AppColors.darkGreen)
                                : colorScheme.error,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),

        // Retake + Home buttons
        SizedBox(
          height: 52,
          child: FilledButton.icon(
            onPressed: onRetake,
            icon: const Icon(Icons.replay_rounded),
            label: const Text('Retake Quiz'),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 52,
          child: OutlinedButton.icon(
            onPressed: onGoHome,
            icon: const Icon(Icons.home_rounded),
            label: const Text('Back to Home'),
          ),
        ),
      ],
    );
  }
}

class _ResultStatCard extends StatelessWidget {
  const _ResultStatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.backgroundColor,
    required this.accentColor,
    required this.borderColor,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color backgroundColor;
  final Color accentColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      color: backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: borderColor),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
        child: Column(
          children: [
            Icon(icon, color: accentColor, size: 22),
            const SizedBox(height: 6),
            Text(
              value,
              style: textTheme.headlineSmall?.copyWith(
                color: accentColor,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: textTheme.labelSmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
