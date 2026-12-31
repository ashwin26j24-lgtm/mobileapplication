import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';

/// Displays one practice question at a time with immediate answer feedback.
class PracticeSessionScreen extends StatefulWidget {
  const PracticeSessionScreen({
    super.key,
    required this.config,
    required this.topicLabel,
    required this.questions,
    this.onSessionCompleted,
  });

  final PracticeConfig config;
  final String topicLabel;
  final List<PracticeQuestion> questions;
  final void Function(int correctCount, int totalCount)? onSessionCompleted;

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
      widget.onSessionCompleted?.call(_score, widget.questions.length);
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
    final total = widget.questions.length;

    if (_finished) {
      final percent = total > 0 ? ((_score / total) * 100).round() : 0;
      return Scaffold(
        appBar: AppBar(title: Text(widget.topicLabel)),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.emoji_events_rounded, size: 68, color: colors.tertiary),
              const SizedBox(height: AppSpacing.md),
              Text('Session Complete!', style: textTheme.headlineSmall),
              const SizedBox(height: AppSpacing.sm),
              Text(
                '${widget.config.difficulty.label} • $_score / $total ($percent%)',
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
    final progress = total > 0 ? (_index + (answered ? 1 : 0)) / total : 0.0;

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.topicLabel} (${widget.config.difficulty.label})'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      'Question ${_index + 1} of $total',
                      style: textTheme.labelMedium?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: colors.secondaryContainer,
                        borderRadius: BorderRadius.circular(AppSpacing.pillRadius),
                      ),
                      child: Text(
                        'Score: $_score',
                        style: textTheme.labelSmall?.copyWith(
                          color: colors.secondary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppSpacing.pillRadius),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 7,
                    backgroundColor: colors.primaryContainer,
                    valueColor: AlwaysStoppedAnimation<Color>(colors.primary),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 260),
              child: ListView(
                key: ValueKey('question-${question.id}-$_index'),
                padding: AppSpacing.screenPadding,
                children: [
                  Text(
                    question.topicLabel.toUpperCase(),
                    style: textTheme.labelSmall?.copyWith(
                      color: colors.secondary,
                      letterSpacing: 0.9,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  AskoraCard(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Text(
                      question.prompt,
                      style: textTheme.titleLarge,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  ...List.generate(
                    question.options.length,
                    (optIndex) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: AnswerOptionTile(
                        index: optIndex,
                        label: question.options[optIndex],
                        isAnswered: answered,
                        isSelected: _selectedOption == optIndex,
                        isCorrectOption: optIndex == question.correctIndex,
                        onTap: () => _choose(optIndex),
                      ),
                    ),
                  ),
                  if (answered) ...[
                    const SizedBox(height: AppSpacing.xs),
                    PracticeFeedbackBanner(
                      isCorrect: isCorrect,
                      explanation: question.explanation,
                      correctAnswerText:
                          isCorrect ? null : question.options[question.correctIndex],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    SizedBox(
                      height: 52,
                      child: FilledButton.icon(
                        onPressed: _next,
                        icon: Icon(
                          _index + 1 >= total
                              ? Icons.flag_rounded
                              : Icons.arrow_forward_rounded,
                        ),
                        label: Text(
                          _index + 1 >= total ? 'View Results' : 'Next Question',
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
