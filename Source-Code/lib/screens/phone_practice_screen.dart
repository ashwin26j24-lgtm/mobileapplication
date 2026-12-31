import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';

/// Displays an example telephone dialogue and an interactive reply practice drill.
class PhonePracticeScreen extends StatefulWidget {
  const PhonePracticeScreen({
    super.key,
    required this.scenario,
  });

  final PhoneScenario scenario;

  @override
  State<PhonePracticeScreen> createState() => _PhonePracticeScreenState();
}

class _PhonePracticeScreenState extends State<PhonePracticeScreen> {
  bool _isPracticeMode = false;
  int _stepIndex = 0;
  int? _selectedOption;
  int _correctCount = 0;
  bool _finished = false;

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    final step = widget.scenario.practiceSteps[_stepIndex];
    setState(() {
      _selectedOption = index;
      if (index == step.correctIndex) {
        _correctCount++;
      }
    });
  }

  void _nextStep() {
    if (_stepIndex + 1 >= widget.scenario.practiceSteps.length) {
      setState(() => _finished = true);
      return;
    }
    setState(() {
      _stepIndex++;
      _selectedOption = null;
    });
  }

  void _restartPractice() {
    setState(() {
      _stepIndex = 0;
      _selectedOption = null;
      _correctCount = 0;
      _finished = false;
    });
  }

  Widget _buildDialogueView() {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Text(widget.scenario.subtitle, style: textTheme.bodyMedium),
        const SizedBox(height: AppSpacing.md),
        ...widget.scenario.exampleDialogue.map((line) {
          final isCaller = line.isCaller;
          return Align(
            alignment: isCaller ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              constraints: const BoxConstraints(maxWidth: 310),
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isCaller ? colors.primaryContainer : colors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isCaller
                      ? colors.primary.withValues(alpha: 0.25)
                      : colors.outline,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    line.speaker.toUpperCase(),
                    style: textTheme.labelSmall?.copyWith(
                      color: isCaller ? colors.primary : colors.secondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(line.text, style: textTheme.bodyMedium?.copyWith(
                    color: colors.onSurface,
                  )),
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: AppSpacing.md),
        AskoraCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Key Call Tips', style: textTheme.titleSmall),
              const SizedBox(height: 8),
              ...widget.scenario.keyTips.map(
                (tip) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.check_circle_outline,
                          size: 16, color: colors.secondary),
                      const SizedBox(width: 8),
                      Expanded(child: Text(tip, style: textTheme.bodySmall)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        SizedBox(
          height: 50,
          child: FilledButton.icon(
            onPressed: () => setState(() => _isPracticeMode = true),
            icon: const Icon(Icons.play_arrow_rounded),
            label: const Text('Start Interactive Practice'),
          ),
        ),
      ],
    );
  }

  Widget _buildPracticeView() {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final steps = widget.scenario.practiceSteps;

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
              'You picked $_correctCount of ${steps.length} best responses.',
              style: textTheme.bodyLarge,
            ),
            const SizedBox(height: AppSpacing.xl),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton.icon(
                onPressed: _restartPractice,
                icon: const Icon(Icons.replay_rounded),
                label: const Text('Practice Again'),
              ),
            ),
          ],
        ),
      );
    }

    final step = steps[_stepIndex];
    final answered = _selectedOption != null;
    final isCorrect = _selectedOption == step.correctIndex;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Text(
          'STEP ${_stepIndex + 1} OF ${steps.length}',
          style: textTheme.labelSmall?.copyWith(color: colors.primary),
        ),
        const SizedBox(height: AppSpacing.sm),
        AskoraCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                step.promptSpeaker.toUpperCase(),
                style: textTheme.labelSmall?.copyWith(color: colors.secondary),
              ),
              const SizedBox(height: 6),
              Text(step.promptLine, style: textTheme.titleMedium),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text('Choose the clearest response:', style: textTheme.titleSmall),
        const SizedBox(height: 10),
        ...List.generate(step.options.length, (index) {
          final option = step.options[index];
          Color? borderColor;
          Color? bgColor;
          if (answered) {
            if (index == step.correctIndex) {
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
                      Expanded(child: Text(option, style: textTheme.bodyMedium?.copyWith(
                        color: colors.onSurface,
                        fontWeight: FontWeight.w500,
                      ))),
                      if (answered && index == step.correctIndex)
                        Icon(Icons.check_circle, color: colors.secondary),
                      if (answered &&
                          index == _selectedOption &&
                          index != step.correctIndex)
                        Icon(Icons.cancel, color: colors.error),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
        if (answered) ...[
          const SizedBox(height: 6),
          AskoraCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isCorrect ? 'Great choice!' : 'Good try — here is a tip:',
                  style: textTheme.titleSmall?.copyWith(
                    color: isCorrect ? colors.secondary : colors.error,
                  ),
                ),
                const SizedBox(height: 4),
                Text(step.feedback, style: textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            height: 50,
            child: FilledButton(
              onPressed: _nextStep,
              child: Text(
                _stepIndex + 1 >= steps.length ? 'See Result' : 'Next Prompt',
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
      appBar: AppBar(title: Text(widget.scenario.title)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 6),
            child: SegmentedButton<bool>(
              segments: const [
                ButtonSegment<bool>(
                  value: false,
                  icon: Icon(Icons.chat_outlined),
                  label: Text('Example'),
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
            child: _isPracticeMode ? _buildPracticeView() : _buildDialogueView(),
          ),
        ],
      ),
    );
  }
}
