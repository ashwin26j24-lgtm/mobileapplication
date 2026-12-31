import 'package:material_ui/material_ui.dart';

import '../services/services.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';

/// Explains English prepositions with examples and interactive fill-in drills.
class PrepositionPracticeScreen extends StatefulWidget {
  const PrepositionPracticeScreen({
    super.key,
    this.service = const PrepositionService(),
  });

  final PrepositionService service;

  @override
  State<PrepositionPracticeScreen> createState() =>
      _PrepositionPracticeScreenState();
}

class _PrepositionPracticeScreenState extends State<PrepositionPracticeScreen> {
  bool _isPracticeMode = false;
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
    final groups = widget.service.getGroups();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        ...groups.map(
          (group) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: AskoraCard(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(group.title, style: textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(group.summary, style: textTheme.bodySmall),
                  const SizedBox(height: 12),
                  ...group.rules.map(
                    (rule) => Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerHighest
                            .withValues(alpha: 0.45),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: colors.primaryContainer,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              rule.word,
                              style: textTheme.labelLarge?.copyWith(
                                color: colors.primary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  rule.usage,
                                  style: textTheme.bodySmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  '"${rule.example}"',
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: colors.onSurface,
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
              ),
            ),
          ),
        ),
        SizedBox(
          height: 50,
          child: FilledButton.icon(
            onPressed: () => setState(() => _isPracticeMode = true),
            icon: const Icon(Icons.play_arrow_rounded),
            label: const Text('Start Preposition Practice'),
          ),
        ),
      ],
    );
  }

  Widget _buildPracticeView() {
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
            Text('Practice Complete!', style: textTheme.headlineSmall),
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
                label: const Text('Practice Again'),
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
          'QUESTION ${_exerciseIndex + 1} OF ${exercises.length}',
          style: textTheme.labelSmall?.copyWith(color: colors.primary),
        ),
        const SizedBox(height: AppSpacing.sm),
        AskoraCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Text(exercise.sentence, style: textTheme.titleMedium),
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
                          style: textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w700,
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
                  isCorrect ? 'Well done!' : 'Remember this rule:',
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
                    : 'Next Question',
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
      appBar: AppBar(title: const Text('Preposition Practice')),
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
                  icon: Icon(Icons.quiz_outlined),
                  label: Text('Practice'),
                ),
              ],
              selected: {_isPracticeMode},
              onSelectionChanged: (selection) {
                setState(() => _isPracticeMode = selection.first);
              },
            ),
          ),
          Expanded(
            child: _isPracticeMode ? _buildPracticeView() : _buildGuideView(),
          ),
        ],
      ),
    );
  }
}
