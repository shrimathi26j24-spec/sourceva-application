import 'package:flutter/material.dart';

import 'package:sourceva/data/navigation_data.dart';
import 'package:sourceva/utils/app_colors.dart';
import 'package:sourceva/widgets/responsive_layout.dart';

/// Interactive quiz tab testing public-information and source-check skills.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final List<QuizQuestionItem> _questions = NavigationData.starterQuiz;

  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;
  bool _isFinished = false;

  QuizQuestionItem get _currentQuestion => _questions[_currentIndex];

  void _selectOption(int index) {
    if (_selectedOption != null) {
      return;
    }

    setState(() {
      _selectedOption = index;
      if (index == _currentQuestion.correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    } else {
      setState(() {
        _isFinished = true;
      });
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentIndex = 0;
      _selectedOption = null;
      _score = 0;
      _isFinished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveContainer(
            maxWidth: 720,
            child: _isFinished ? _buildSummary(context) : _buildQuestion(context),
          ),
        ),
      ),
    );
  }

  Widget _buildQuestion(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final hasAnswered = _selectedOption != null;
    final progress = (_currentIndex + 1) / _questions.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(
              'Question ${_currentIndex + 1} of ${_questions.length}',
              style: textTheme.labelLarge?.copyWith(color: colorScheme.primary),
            ),
            const Spacer(),
            Text(
              'Score: $_score',
              style: textTheme.labelLarge?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: colorScheme.primaryContainer.withValues(alpha: 0.55),
            valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
          ),
        ),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              _currentQuestion.question,
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
        ),
        const SizedBox(height: 16),
        for (var i = 0; i < _currentQuestion.options.length; i++) ...[
          _OptionTile(
            label: _currentQuestion.options[i],
            isSelected: _selectedOption == i,
            isCorrect: i == _currentQuestion.correctIndex,
            revealAnswer: hasAnswered,
            onTap: () => _selectOption(i),
          ),
          const SizedBox(height: 10),
        ],
        if (hasAnswered) ...[
          const SizedBox(height: 8),
          Card(
            color: colorScheme.primaryContainer.withValues(alpha: 0.65),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    _selectedOption == _currentQuestion.correctIndex
                        ? Icons.check_circle_rounded
                        : Icons.info_rounded,
                    color: colorScheme.primary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _currentQuestion.explanation,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: _nextQuestion,
            icon: Icon(
              _currentIndex == _questions.length - 1
                  ? Icons.flag_rounded
                  : Icons.arrow_forward_rounded,
            ),
            iconAlignment: IconAlignment.end,
            label: Text(
              _currentIndex == _questions.length - 1
                  ? 'View Results'
                  : 'Next Question',
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSummary(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final percent = ((_score / _questions.length) * 100).round();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Icon(
                Icons.emoji_events_rounded,
                size: 38,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Quiz Complete!',
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'You scored $_score out of ${_questions.length} ($percent%).',
              textAlign: TextAlign.center,
              style: textTheme.bodyLarge,
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _restartQuiz,
                icon: const Icon(Icons.replay_rounded),
                label: const Text('Retake Quiz'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.isSelected,
    required this.isCorrect,
    required this.revealAnswer,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final bool isCorrect;
  final bool revealAnswer;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    Color backgroundColor = colorScheme.surface;
    Color borderColor = colorScheme.outlineVariant;
    IconData leadingIcon = Icons.radio_button_unchecked_rounded;
    Color iconColor = colorScheme.outline;

    if (revealAnswer) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      if (isCorrect) {
        backgroundColor = isDark
            ? AppColors.darkContainer
            : AppColors.lightGreen.withValues(alpha: 0.7);
        borderColor = AppColors.success;
        leadingIcon = Icons.check_circle_rounded;
        iconColor = isDark ? AppColors.paleGreen : AppColors.success;
      } else if (isSelected) {
        backgroundColor = colorScheme.error.withValues(alpha: 0.1);
        borderColor = colorScheme.error;
        leadingIcon = Icons.cancel_rounded;
        iconColor = colorScheme.error;
      }
    }

    return Material(
      color: backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: borderColor, width: isSelected || (revealAnswer && isCorrect) ? 1.5 : 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: revealAnswer ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(leadingIcon, color: iconColor, size: 22),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: textTheme.bodyLarge?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
