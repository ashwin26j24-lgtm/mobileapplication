import 'package:material_ui/material_ui.dart';

import '../services/services.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';

/// Teaches English question formation with patterns, examples, and interactive exercises.
class QuestionFormationScreen extends StatefulWidget {
  const QuestionFormationScreen({
    super.key,
    this.service = const QuestionFormationService(),
  });

  final QuestionFormationService service;

  @override
  State<QuestionFormationScreen> createState() =>
      _QuestionFormationScreenState();
}

class _QuestionFormationScreenState extends State<QuestionFormationScreen> {
  bool _isExerciseMode = false;
  int _exerciseIndex = 0;
  int? _selectedOption;
  int _correctCount = 0;
  bool _finished = false;

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    final exercise = widget.service.getExercises()[_exerciseIndex];
    setState(() {
      _selectedOption = index;
      if (index == exercise.correctIndex) {
        _correctCount++;
      }
    });
  }

  void _nextExercise() {
    final total = widget.service.getExercises().length;
    if (_exerciseIndex + 1 >= total) {
      setState(() => _finished = true);
      return;
    }
    setState(() {
      _exerciseIndex++;
      _selectedOption = null;
    });
  }

  void _restart() {
    setState(() {
      _exerciseIndex = 0;
      _selectedOption = null;
      _correctCount = 0;
      _finished = false;
    });
  }

  Widget _buildGuideView() {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final patterns = widget.service.getPatterns();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        ...patterns.map(
          (pattern) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: AskoraCard(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(pattern.title, style: textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      pattern.formula,
                      style: textTheme.labelLarge?.copyWith(
                        color: colors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(pattern.explanation, style: textTheme.bodyMedium),
                  const SizedBox(height: 12),
                  ...pattern.examples.map(
                    (ex) => Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerHighest
                            .withValues(alpha: 0.45),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Statement: ${ex.statement}',
                            style: textTheme.bodySmall,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Question: ${ex.question}',
                            style: textTheme.bodyMedium?.copyWith(
                              color: colors.onSurface,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Note: ${ex.note}',
                            style: textTheme.labelSmall?.copyWith(
                              color: colors.secondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 50,
          child: FilledButton.icon(
            onPressed: () => setState(() => _isExerciseMode = true),
            icon: const Icon(Icons.play_arrow_rounded),
            label: const Text('Start Exercises'),
          ),
        ),
      ],
    );
  }

  Widget _buildExerciseView() {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final exercises = widget.service.getExercises();

    if (_finished) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.emoji_events_rounded, size: 64, color: colors.tertiary),
            const SizedBox(height: AppSpacing.md),
            Text('Exercises Complete!', style: textTheme.headlineSmall),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Score: $_correctCount / ${exercises.length}',
              style: textTheme.titleLarge?.copyWith(color: colors.primary),
            ),
            const SizedBox(height: AppSpacing.xl),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton.icon(
                onPressed: _restart,
                icon: const Icon(Icons.replay_rounded),
                label: const Text('Try Again'),
              ),
            ),
          ],
        ),
      );
    }

    final exercise = exercises[_exerciseIndex];
    final answered = _selectedOption != null;
    final isCorrect = _selectedOption == exercise.correctIndex;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Text(
          'EXERCISE ${_exerciseIndex + 1} OF ${exercises.length}',
          style: textTheme.labelSmall?.copyWith(color: colors.primary),
        ),
        const SizedBox(height: AppSpacing.sm),
        AskoraCard(
          child: Text(exercise.prompt, style: textTheme.titleMedium),
        ),
        const SizedBox(height: AppSpacing.md),
        ...List.generate(exercise.options.length, (index) {
          final option = exercise.options[index];
          Color? borderColor;
          Color? bgColor;
          if (answered) {
            if (index == exercise.correctIndex) {
              borderColor = colors.secondary;
              bgColor = colors.secondaryContainer;
            } else if (index == _selectedOption) {
              borderColor = colors.error;
              bgColor = colors.errorContainer.withValues(alpha: 0.55);
            }
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              color: bgColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(color: borderColor ?? colors.outline),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => _selectOption(index),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          option,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colors.onSurface,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      if (answered && index == exercise.correctIndex)
                        Icon(Icons.check_circle, color: colors.secondary),
                      if (answered &&
                          index == _selectedOption &&
                          index != exercise.correctIndex)
                        Icon(Icons.cancel, color: colors.error),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
        if (answered) ...[
          AskoraCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isCorrect ? 'Correct!' : 'Review the rule:',
                  style: textTheme.titleSmall?.copyWith(
                    color: isCorrect ? colors.secondary : colors.error,
                  ),
                ),
                const SizedBox(height: 4),
                Text(exercise.explanation, style: textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            height: 50,
            child: FilledButton(
              onPressed: _nextExercise,
              child: Text(
                _exerciseIndex + 1 >= exercises.length
                    ? 'See Score'
                    : 'Next Exercise',
              ),
            ),
          ),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Question Formation')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 6),
            child: SegmentedButton<bool>(
              segments: const [
                ButtonSegment<bool>(
                  value: false,
                  icon: Icon(Icons.menu_book_outlined),
                  label: Text('Guide'),
                ),
                ButtonSegment<bool>(
                  value: true,
                  icon: Icon(Icons.edit_note_outlined),
                  label: Text('Exercises'),
                ),
              ],
              selected: {_isExerciseMode},
              onSelectionChanged: (selection) {
                setState(() => _isExerciseMode = selection.first);
              },
            ),
          ),
          Expanded(
            child: _isExerciseMode ? _buildExerciseView() : _buildGuideView(),
          ),
        ],
      ),
    );
  }
}
