import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../services/services.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';
import 'practice_session_screen.dart';

/// Allows users to choose topic, difficulty level, and length before practice.
class PracticeSetupScreen extends StatefulWidget {
  const PracticeSetupScreen({
    super.key,
    this.bankService = const PracticeBankService(),
    this.progressService = const ProgressService(),
  });

  final PracticeBankService bankService;
  final ProgressService progressService;

  @override
  State<PracticeSetupScreen> createState() => _PracticeSetupScreenState();
}

class _PracticeSetupScreenState extends State<PracticeSetupScreen> {
  String _selectedTopicId = 'all';
  DifficultyLevel _selectedDifficulty = DifficultyLevel.beginner;
  int _selectedCount = 5;

  void _startSession() {
    final config = PracticeConfig(
      topicId: _selectedTopicId,
      difficulty: _selectedDifficulty,
      questionCount: _selectedCount,
    );
    final topicLabel = widget.bankService.topicLabelFor(_selectedTopicId);
    final questions = widget.bankService.buildSession(config);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PracticeSessionScreen(
          config: config,
          topicLabel: topicLabel,
          questions: questions,
          onSessionCompleted: (correct, total) {
            widget.progressService.addRecord(
              PracticeRecord(
                id: DateTime.now().microsecondsSinceEpoch.toString(),
                topicLabel: topicLabel,
                difficultyLabel: config.difficulty.label,
                correctAnswers: correct,
                totalQuestions: total,
                completedAtIso: DateTime.now().toIso8601String(),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final topicLabel = widget.bankService.topicLabelFor(_selectedTopicId);

    return Scaffold(
      appBar: AppBar(title: const Text('Practice Setup')),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          Text('Choose Topic', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: PracticeBankService.topics.map((topic) {
              return ChoiceChip(
                label: Text(topic.label),
                selected: _selectedTopicId == topic.id,
                onSelected: (_) => setState(() => _selectedTopicId = topic.id),
              );
            }).toList(),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text('Difficulty Level', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          SegmentedButton<DifficultyLevel>(
            segments: DifficultyLevel.values
                .map(
                  (level) => ButtonSegment<DifficultyLevel>(
                    value: level,
                    label: Text(level.label),
                  ),
                )
                .toList(),
            selected: {_selectedDifficulty},
            onSelectionChanged: (selection) {
              setState(() => _selectedDifficulty = selection.first);
            },
          ),
          const SizedBox(height: AppSpacing.xl),
          Text('Session Length', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: 8,
            children: PracticeBankService.sessionSizes.map((count) {
              return ChoiceChip(
                label: Text('$count questions'),
                selected: _selectedCount == count,
                onSelected: (_) => setState(() => _selectedCount = count),
              );
            }).toList(),
          ),
          const SizedBox(height: AppSpacing.xl),
          AskoraCard(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SESSION SUMMARY',
                  style: textTheme.labelSmall?.copyWith(color: colors.primary),
                ),
                const SizedBox(height: AppSpacing.sm),
                _SummaryRow(label: 'Topic', value: topicLabel),
                _SummaryRow(label: 'Difficulty', value: _selectedDifficulty.label),
                _SummaryRow(label: 'Questions', value: '$_selectedCount items'),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            height: 52,
            child: FilledButton.icon(
              onPressed: _startSession,
              icon: const Icon(Icons.play_arrow_rounded),
              label: const Text('Start Practice'),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Text(label, style: textTheme.bodyMedium),
          const Spacer(),
          Text(value, style: textTheme.titleSmall),
        ],
      ),
    );
  }
}
