import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../services/services.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';

/// Interactive runner supporting fill-in-the-blank, multiple choice, matching,
/// and sentence correction activities offline.
class ActivityRunnerScreen extends StatefulWidget {
  const ActivityRunnerScreen({
    super.key,
    required this.type,
  });

  final ActivityType type;

  @override
  State<ActivityRunnerScreen> createState() => _ActivityRunnerScreenState();
}

class _ActivityRunnerScreenState extends State<ActivityRunnerScreen> {
  final TextEditingController _textController = TextEditingController();
  int _index = 0;
  int _score = 0;
  bool _checked = false;
  bool _wasCorrect = false;
  bool _showHint = false;
  int? _selectedOption;
  bool _finished = false;

  // Matching activity state.
  String? _selectedLeftId;
  final Set<String> _matchedIds = {};
  bool _wrongMatch = false;
  late List<MatchPair> _rightItems;

  @override
  void initState() {
    super.initState();
    _rightItems = LearningActivityService.matchPairs.reversed.toList();
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  String get _title {
    switch (widget.type) {
      case ActivityType.fillInBlank:
        return 'Fill in the Blanks';
      case ActivityType.multipleChoice:
        return 'Multiple Choice';
      case ActivityType.matching:
        return 'Matching Pairs';
      case ActivityType.sentenceCorrection:
        return 'Sentence Correction';
    }
  }

  void _reset() {
    setState(() {
      _index = 0;
      _score = 0;
      _checked = false;
      _wasCorrect = false;
      _showHint = false;
      _selectedOption = null;
      _finished = false;
      _selectedLeftId = null;
      _matchedIds.clear();
      _wrongMatch = false;
      _textController.clear();
    });
  }

  void _advance(int total) {
    if (_index + 1 >= total) {
      setState(() => _finished = true);
      return;
    }
    setState(() {
      _index++;
      _checked = false;
      _wasCorrect = false;
      _showHint = false;
      _selectedOption = null;
      _textController.clear();
    });
  }

  Widget _buildFinished(int total) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.emoji_events_rounded, size: 64, color: colors.tertiary),
          const SizedBox(height: AppSpacing.md),
          Text('Activity Complete!', style: textTheme.headlineSmall),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Score: $_score / $total',
            style: textTheme.titleLarge?.copyWith(color: colors.primary),
          ),
          const SizedBox(height: AppSpacing.xl),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: FilledButton.icon(
              onPressed: _reset,
              icon: const Icon(Icons.replay_rounded),
              label: const Text('Try Again'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFillBlank() {
    final items = LearningActivityService.fillBlanks;
    if (_finished) return _buildFinished(items.length);
    final item = items[_index];
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: AppSpacing.screenPadding,
      children: [
        Text(
          'ITEM ${_index + 1} OF ${items.length}',
          style: textTheme.labelSmall?.copyWith(color: colors.primary),
        ),
        const SizedBox(height: AppSpacing.sm),
        AskoraCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Text(item.sentence, style: textTheme.titleMedium),
        ),
        const SizedBox(height: AppSpacing.md),
        TextField(
          controller: _textController,
          enabled: !_checked,
          decoration: const InputDecoration(
            labelText: 'Type the missing word',
            hintText: 'Enter your answer',
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: () => setState(() => _showHint = !_showHint),
            icon: const Icon(Icons.lightbulb_outline_rounded, size: 18),
            label: Text(_showHint ? 'Hide hint' : 'Show hint'),
          ),
        ),
        if (_showHint)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text('Hint: ${item.hint}', style: textTheme.bodySmall),
          ),
        if (!_checked)
          SizedBox(
            height: 50,
            child: FilledButton(
              onPressed: () {
                final ok = LearningActivityService.matchesAnswer(
                  _textController.text,
                  item.answer,
                );
                setState(() {
                  _checked = true;
                  _wasCorrect = ok;
                  if (ok) _score++;
                });
              },
              child: const Text('Check Answer'),
            ),
          )
        else ...[
          AskoraCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _wasCorrect ? 'Correct!' : 'Expected: ${item.answer}',
                  style: textTheme.titleSmall?.copyWith(
                    color: _wasCorrect ? colors.secondary : colors.error,
                  ),
                ),
                const SizedBox(height: 4),
                Text(item.explanation, style: textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            height: 50,
            child: FilledButton(
              onPressed: () => _advance(items.length),
              child: Text(
                _index + 1 >= items.length ? 'See Score' : 'Next Item',
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildMultipleChoice() {
    final items = LearningActivityService.multipleChoice;
    if (_finished) return _buildFinished(items.length);
    final item = items[_index];
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final answered = _selectedOption != null;

    return ListView(
      padding: AppSpacing.screenPadding,
      children: [
        Text(
          'QUESTION ${_index + 1} OF ${items.length}',
          style: textTheme.labelSmall?.copyWith(color: colors.primary),
        ),
        const SizedBox(height: AppSpacing.sm),
        AskoraCard(child: Text(item.question, style: textTheme.titleMedium)),
        const SizedBox(height: AppSpacing.md),
        ...List.generate(item.options.length, (optIndex) {
          Color? borderColor;
          Color? bgColor;
          if (answered) {
            if (optIndex == item.correctIndex) {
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
                onTap: () {
                  if (answered) return;
                  setState(() {
                    _selectedOption = optIndex;
                    _wasCorrect = optIndex == item.correctIndex;
                    if (_wasCorrect) _score++;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.options[optIndex],
                          style: textTheme.bodyMedium?.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                      ),
                      if (answered && optIndex == item.correctIndex)
                        Icon(Icons.check_circle, color: colors.secondary),
                      if (answered &&
                          optIndex == _selectedOption &&
                          optIndex != item.correctIndex)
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
                  _wasCorrect ? 'Correct!' : 'Good try:',
                  style: textTheme.titleSmall?.copyWith(
                    color: _wasCorrect ? colors.secondary : colors.error,
                  ),
                ),
                const SizedBox(height: 4),
                Text(item.explanation, style: textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            height: 50,
            child: FilledButton(
              onPressed: () => _advance(items.length),
              child: Text(
                _index + 1 >= items.length ? 'See Score' : 'Next Question',
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildMatching() {
    final pairs = LearningActivityService.matchPairs;
    final allMatched = _matchedIds.length == pairs.length;
    if (allMatched) {
      _score = pairs.length;
      return _buildFinished(pairs.length);
    }
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: AppSpacing.screenPadding,
      children: [
        Text(
          'Tap a phrase on the left, then its matching meaning on the right.',
          style: textTheme.bodyMedium,
        ),
        if (_wrongMatch) ...[
          const SizedBox(height: 8),
          Text(
            'Not a match — try another pair.',
            style: textTheme.labelMedium?.copyWith(color: colors.error),
          ),
        ],
        const SizedBox(height: AppSpacing.md),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                children: pairs.map((pair) {
                  final matched = _matchedIds.contains(pair.id);
                  final selected = _selectedLeftId == pair.id;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      color: matched
                          ? colors.secondaryContainer
                          : selected
                              ? colors.primaryContainer
                              : null,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: matched
                              ? colors.secondary
                              : selected
                                  ? colors.primary
                                  : colors.outline,
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: matched
                            ? null
                            : () {
                                setState(() {
                                  _selectedLeftId = pair.id;
                                  _wrongMatch = false;
                                });
                              },
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: SizedBox(
                            width: double.infinity,
                            child: Text(
                              pair.left,
                              style: textTheme.titleSmall,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                children: _rightItems.map((pair) {
                  final matched = _matchedIds.contains(pair.id);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      color: matched ? colors.secondaryContainer : null,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: matched ? colors.secondary : colors.outline,
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: matched || _selectedLeftId == null
                            ? null
                            : () {
                                setState(() {
                                  if (_selectedLeftId == pair.id) {
                                    _matchedIds.add(pair.id);
                                    _selectedLeftId = null;
                                    _wrongMatch = false;
                                  } else {
                                    _wrongMatch = true;
                                  }
                                });
                              },
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: SizedBox(
                            width: double.infinity,
                            child: Text(
                              pair.right,
                              style: textTheme.bodyMedium?.copyWith(
                                color: colors.onSurface,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSentenceCorrection() {
    final items = LearningActivityService.sentenceCorrections;
    if (_finished) return _buildFinished(items.length);
    final item = items[_index];
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: AppSpacing.screenPadding,
      children: [
        Text(
          'SENTENCE ${_index + 1} OF ${items.length}',
          style: textTheme.labelSmall?.copyWith(color: colors.primary),
        ),
        const SizedBox(height: AppSpacing.sm),
        AskoraCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'FIX THIS SENTENCE',
                style: textTheme.labelSmall?.copyWith(color: colors.error),
              ),
              const SizedBox(height: 6),
              Text(item.incorrectSentence, style: textTheme.titleMedium),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        TextField(
          controller: _textController,
          enabled: !_checked,
          maxLines: 2,
          decoration: const InputDecoration(
            labelText: 'Corrected sentence',
            hintText: 'Rewrite the sentence properly',
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        if (!_checked)
          SizedBox(
            height: 50,
            child: FilledButton(
              onPressed: () {
                final ok = LearningActivityService.matchesAnswer(
                  _textController.text,
                  item.correctedSentence,
                );
                setState(() {
                  _checked = true;
                  _wasCorrect = ok;
                  if (ok) _score++;
                });
              },
              child: const Text('Check Sentence'),
            ),
          )
        else ...[
          AskoraCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _wasCorrect ? 'Spot on!' : 'Suggested correction:',
                  style: textTheme.titleSmall?.copyWith(
                    color: _wasCorrect ? colors.secondary : colors.error,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.correctedSentence,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(item.explanation, style: textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            height: 50,
            child: FilledButton(
              onPressed: () => _advance(items.length),
              child: Text(
                _index + 1 >= items.length ? 'See Score' : 'Next Sentence',
              ),
            ),
          ),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget body;
    switch (widget.type) {
      case ActivityType.fillInBlank:
        body = _buildFillBlank();
      case ActivityType.multipleChoice:
        body = _buildMultipleChoice();
      case ActivityType.matching:
        body = _buildMatching();
      case ActivityType.sentenceCorrection:
        body = _buildSentenceCorrection();
    }

    return Scaffold(
      appBar: AppBar(title: Text(_title)),
      body: body,
    );
  }
}
