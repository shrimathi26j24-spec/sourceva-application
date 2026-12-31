import 'package:flutter/material.dart';

import 'package:sourceva/data/navigation_data.dart';
import 'package:sourceva/data/quiz_bank_data.dart';
import 'package:sourceva/utils/app_colors.dart';
import 'package:sourceva/widgets/responsive_layout.dart';

/// Interactive 4-option MCQ quiz with question numbers, progress bar,
/// explicit answer submission, feedback banner, category filtering,
/// and question/option randomization across the 32-question bank.
class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    this.randomize = true,
    this.initialCategory = QuizBankData.allCategories,
  });

  final bool randomize;
  final String initialCategory;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const List<String> _optionLabels = ['A', 'B', 'C', 'D'];

  final Map<int, bool> _results = {};

  late List<QuizQuestionItem> _questions;
  late bool _randomize;
  late String _selectedCategory;

  int _currentIndex = 0;
  int? _selectedOption;
  bool _isSubmitted = false;
  int _score = 0;
  bool _isFinished = false;

  QuizQuestionItem get _currentQuestion => _questions[_currentIndex];

  @override
  void initState() {
    super.initState();
    _randomize = widget.randomize;
    _selectedCategory = widget.initialCategory;
    _questions = QuizBankData.buildQuiz(
      category: _selectedCategory,
      randomize: _randomize,
    );
  }

  void _selectOption(int index) {
    if (_isSubmitted) {
      return;
    }

    setState(() {
      _selectedOption = index;
    });
  }

  void _submitAnswer() {
    if (_selectedOption == null || _isSubmitted) {
      return;
    }

    final isCorrect = _selectedOption == _currentQuestion.correctIndex;
    setState(() {
      _isSubmitted = true;
      _results[_currentIndex] = isCorrect;
      if (isCorrect) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
        _isSubmitted = false;
      });
    } else {
      setState(() {
        _isFinished = true;
      });
    }
  }

  void _restartQuiz({bool? randomize, String? category}) {
    final nextRandomize = randomize ?? _randomize;
    final nextCategory = category ?? _selectedCategory;
    setState(() {
      _randomize = nextRandomize;
      _selectedCategory = nextCategory;
      _questions = QuizBankData.buildQuiz(
        category: _selectedCategory,
        randomize: _randomize,
      );
      _results.clear();
      _currentIndex = 0;
      _selectedOption = null;
      _isSubmitted = false;
      _score = 0;
      _isFinished = false;
    });
  }

  void _openQuizOptions() {
    String tempCategory = _selectedCategory;
    bool tempRandomize = _randomize;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final textTheme = Theme.of(context).textTheme;
            final colorScheme = Theme.of(context).colorScheme;
            final allOptions = [
              QuizBankData.allCategories,
              ...QuizBankData.categoryNames,
            ];

            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Quiz Options',
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      value: tempRandomize,
                      activeThumbColor: colorScheme.primary,
                      onChanged: (value) {
                        setSheetState(() {
                          tempRandomize = value;
                        });
                      },
                      title: const Text('Randomize questions & options'),
                      subtitle: const Text(
                        'Shuffles question order and A–D choices each round.',
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Filter by Category',
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final cat in allOptions)
                          ChoiceChip(
                            label: Text(cat),
                            selected: tempCategory == cat,
                            onSelected: (_) {
                              setSheetState(() {
                                tempCategory = cat;
                              });
                            },
                          ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    FilledButton.icon(
                      onPressed: () {
                        Navigator.of(sheetContext).pop();
                        _restartQuiz(
                          randomize: tempRandomize,
                          category: tempCategory,
                        );
                      },
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text('Start Quiz'),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz'),
        actions: [
          IconButton(
            onPressed: () => _restartQuiz(randomize: true),
            tooltip: 'Shuffle quiz',
            icon: const Icon(Icons.shuffle_rounded),
          ),
          IconButton(
            onPressed: _openQuizOptions,
            tooltip: 'Quiz options',
            icon: const Icon(Icons.tune_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveContainer(
            maxWidth: 740,
            child: _isFinished ? _buildSummary(context) : _buildQuestion(context),
          ),
        ),
      ),
    );
  }

  Widget _buildQuestion(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final progress = (_isSubmitted ? _currentIndex + 1 : _currentIndex) /
        _questions.length;
    final isLastQuestion = _currentIndex == _questions.length - 1;
    final isCorrect = _isSubmitted &&
        _selectedOption == _currentQuestion.correctIndex;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Question number + Score header
        Row(
          children: [
            Text(
              'Question ${_currentIndex + 1} of ${_questions.length}',
              style: textTheme.titleSmall?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Score: $_score/${_results.length}',
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onPrimaryContainer,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Progress bar
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: colorScheme.primaryContainer.withValues(alpha: 0.55),
            valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
          ),
        ),
        const SizedBox(height: 14),

        // Numbered question step pills
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(_questions.length, (index) {
              final result = _results[index];
              final isCurrent = index == _currentIndex;

              Color pillBg = colorScheme.surface;
              Color pillFg = colorScheme.onSurfaceVariant;
              Color borderColor = colorScheme.outlineVariant;

              if (result == true) {
                pillBg = isDark ? AppColors.darkContainer : AppColors.lightGreen;
                pillFg = isDark ? AppColors.paleGreen : AppColors.darkGreen;
                borderColor = AppColors.success;
              } else if (result == false) {
                pillBg = colorScheme.error.withValues(alpha: 0.14);
                pillFg = colorScheme.error;
                borderColor = colorScheme.error;
              } else if (isCurrent) {
                pillBg = colorScheme.primary;
                pillFg = colorScheme.onPrimary;
                borderColor = colorScheme.primary;
              }

              return Container(
                width: 32,
                height: 32,
                margin: const EdgeInsets.only(right: 8),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: pillBg,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: borderColor),
                ),
                child: Text(
                  '${index + 1}',
                  style: textTheme.labelMedium?.copyWith(
                    color: pillFg,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(height: 16),

        // Question card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    _currentQuestion.category,
                    style: textTheme.labelSmall?.copyWith(
                      color: colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  _currentQuestion.question,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Four MCQ options (A–D)
        for (var i = 0; i < _currentQuestion.options.length; i++) ...[
          _OptionTile(
            optionCode: i < _optionLabels.length ? _optionLabels[i] : '${i + 1}',
            label: _currentQuestion.options[i],
            isSelected: _selectedOption == i,
            isCorrect: i == _currentQuestion.correctIndex,
            revealAnswer: _isSubmitted,
            onTap: () => _selectOption(i),
          ),
          const SizedBox(height: 10),
        ],

        // Feedback banner after submission
        if (_isSubmitted) ...[
          const SizedBox(height: 6),
          Card(
            color: isCorrect
                ? (isDark ? AppColors.darkContainer : AppColors.lightGreen)
                : colorScheme.error.withValues(alpha: isDark ? 0.2 : 0.08),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: BorderSide(
                color: isCorrect ? AppColors.success : colorScheme.error,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    isCorrect
                        ? Icons.check_circle_rounded
                        : Icons.cancel_rounded,
                    color: isCorrect
                        ? (isDark ? AppColors.paleGreen : AppColors.success)
                        : colorScheme.error,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isCorrect ? 'Correct Answer!' : 'Incorrect Answer',
                          style: textTheme.titleSmall?.copyWith(
                            color: isCorrect
                                ? (isDark
                                    ? AppColors.paleGreen
                                    : AppColors.darkGreen)
                                : colorScheme.error,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _currentQuestion.explanation,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: 18),

        // Submit Answer or Next Question / View Results button
        SizedBox(
          height: 52,
          child: _isSubmitted
              ? FilledButton.icon(
                  onPressed: _nextQuestion,
                  icon: Icon(
                    isLastQuestion
                        ? Icons.flag_rounded
                        : Icons.arrow_forward_rounded,
                  ),
                  iconAlignment: IconAlignment.end,
                  label: Text(
                    isLastQuestion ? 'View Results' : 'Next Question',
                  ),
                )
              : FilledButton.icon(
                  onPressed: _selectedOption == null ? null : _submitAnswer,
                  icon: const Icon(Icons.check_rounded),
                  label: const Text('Submit Answer'),
                ),
        ),
      ],
    );
  }

  Widget _buildSummary(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final percent = ((_score / _questions.length) * 100).round();
    final headline = percent >= 80
        ? 'Great Verification Skills!'
        : percent >= 50
            ? 'Good Progress!'
            : 'Keep Practicing!';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          children: [
            Container(
              width: 76,
              height: 76,
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(
                Icons.emoji_events_rounded,
                size: 40,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              headline,
              textAlign: TextAlign.center,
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
            const SizedBox(height: 18),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: _score / _questions.length,
                minHeight: 10,
                backgroundColor:
                    colorScheme.primaryContainer.withValues(alpha: 0.55),
                valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton.icon(
                onPressed: () => _restartQuiz(),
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
    required this.optionCode,
    required this.label,
    required this.isSelected,
    required this.isCorrect,
    required this.revealAnswer,
    required this.onTap,
  });

  final String optionCode;
  final String label;
  final bool isSelected;
  final bool isCorrect;
  final bool revealAnswer;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Color backgroundColor = colorScheme.surface;
    Color borderColor = colorScheme.outlineVariant;
    Color badgeBg = colorScheme.primaryContainer;
    Color badgeFg = colorScheme.onPrimaryContainer;
    Widget? trailing;

    if (revealAnswer) {
      if (isCorrect) {
        backgroundColor = isDark
            ? AppColors.darkContainer
            : AppColors.lightGreen.withValues(alpha: 0.72);
        borderColor = AppColors.success;
        badgeBg = AppColors.success;
        badgeFg = AppColors.white;
        trailing = Icon(
          Icons.check_circle_rounded,
          color: isDark ? AppColors.paleGreen : AppColors.success,
          size: 22,
        );
      } else if (isSelected) {
        backgroundColor = colorScheme.error.withValues(alpha: 0.1);
        borderColor = colorScheme.error;
        badgeBg = colorScheme.error;
        badgeFg = colorScheme.onError;
        trailing = Icon(
          Icons.cancel_rounded,
          color: colorScheme.error,
          size: 22,
        );
      }
    } else if (isSelected) {
      backgroundColor = colorScheme.primaryContainer.withValues(alpha: 0.55);
      borderColor = colorScheme.primary;
      badgeBg = colorScheme.primary;
      badgeFg = colorScheme.onPrimary;
    }

    return Material(
      color: backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: borderColor,
          width: isSelected || (revealAnswer && isCorrect) ? 1.6 : 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: revealAnswer ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  optionCode,
                  style: textTheme.labelLarge?.copyWith(
                    color: badgeFg,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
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
              if (trailing != null) ...[
                const SizedBox(width: 8),
                trailing,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
