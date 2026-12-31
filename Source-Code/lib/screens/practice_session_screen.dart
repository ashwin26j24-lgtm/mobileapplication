import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';

/// Runs a tailored offline practice session built from [PracticeConfig].
class PracticeSessionScreen extends StatefulWidget {
  const PracticeSessionScreen({
    super.key,
    required this.config,
    required this.topicLabel,
    required this.questions,
  });

  final PracticeConfig config;
  final String topicLabel;
  final List<PracticeQuestion> questions;

  @override
  State<PracticeSessionScreen> createState() => _PracticeSessionScreenState();
}

class _PracticeSessionScreenState extends State<PracticeSessionScreen> {
  int _index = 0;
  int? _selectedOption;
  int _score = 0;
  bool _finished = false;

  void _choose(int optionIndex) {
    if (_selectedOption != null) return;
    final question = widget.questions[_index];
    setState(() {
      _selectedOption = optionIndex;
      if (optionIndex == question.correctIndex) {
        _score++;
      }
    });
  }

  void _next() {
    if (_index + 1 >= widget.questions.length) {
      setState(() => _finished = true);
      return;
    }
    setState(() {
      _index++;
      _selectedOption = null;
    });
  }

  void _restart() {
    setState(() {
      _index = 0;
      _selectedOption = null;
      _score = 0;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    if (_finished) {
      final total = widget.questions.length;
      return Scaffold(
        appBar: AppBar(title: Text(widget.topicLabel)),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.emoji_events_rounded, size: 64, color: colors.tertiary),
              const SizedBox(height: AppSpacing.md),
              Text('Session Complete!', style: textTheme.headlineSmall),
              const SizedBox(height: AppSpacing.sm),
              Text(
                '${widget.config.difficulty.label} • Score $_score / $total',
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
              const SizedBox(height: AppSpacing.sm),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Change Topic or Difficulty'),
              ),
            ],
          ),
        ),
      );
    }

    final question = widget.questions[_index];
    final answered = _selectedOption != null;
    final isCorrect = _selectedOption == question.correctIndex;

    return Scaffold(
      appBar: AppBar(title: Text('${widget.topicLabel} (${widget.config.difficulty.label})')),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          Text(
            'QUESTION ${_index + 1} OF ${widget.questions.length} • ${question.topicLabel.toUpperCase()}',
            style: textTheme.labelSmall?.copyWith(color: colors.primary),
          ),
          const SizedBox(height: AppSpacing.sm),
          AskoraCard(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Text(question.prompt, style: textTheme.titleMedium),
          ),
          const SizedBox(height: AppSpacing.md),
          ...List.generate(question.options.length, (optIndex) {
            Color? borderColor;
            Color? bgColor;
            if (answered) {
              if (optIndex == question.correctIndex) {
                borderColor = colors.secondary;
                bgColor = colors.secondaryContainer;
              } else if (optIndex == _selectedOption) {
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
                  onTap: () => _choose(optIndex),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            question.options[optIndex],
                            style: textTheme.bodyMedium?.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                        ),
                        if (answered && optIndex == question.correctIndex)
                          Icon(Icons.check_circle, color: colors.secondary),
                        if (answered &&
                            optIndex == _selectedOption &&
                            optIndex != question.correctIndex)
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
                    isCorrect ? 'Correct!' : 'Review tip:',
                    style: textTheme.titleSmall?.copyWith(
                      color: isCorrect ? colors.secondary : colors.error,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(question.explanation, style: textTheme.bodySmall),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              height: 50,
              child: FilledButton(
                onPressed: _next,
                child: Text(
                  _index + 1 >= widget.questions.length
                      ? 'See Score'
                      : 'Next Question',
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
