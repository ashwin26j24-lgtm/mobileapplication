import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../services/services.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';
import 'achievements_screen.dart';
import 'learning_checklist_screen.dart';

/// Progress tracking tab displaying completed lessons, practice scores,
/// accuracy metrics, weekly activity chart, and checklist access.
class ProgressScreen extends StatefulWidget {
  const ProgressScreen({
    super.key,
    this.progressService = const ProgressService(),
    this.checklistService = const ChecklistService(),
    this.initialRecords,
    this.initialCompletedChecklistIds,
  });

  final ProgressService progressService;
  final ChecklistService checklistService;
  final List<PracticeRecord>? initialRecords;
  final Set<String>? initialCompletedChecklistIds;

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  List<PracticeRecord> _records = [];
  Set<String> _completedChecklistIds = {};

  @override
  void initState() {
    super.initState();
    if (widget.initialRecords != null) {
      _records = List<PracticeRecord>.from(widget.initialRecords!);
    }
    if (widget.initialCompletedChecklistIds != null) {
      _completedChecklistIds =
          Set<String>.from(widget.initialCompletedChecklistIds!);
    }
    if (widget.initialRecords == null ||
        widget.initialCompletedChecklistIds == null) {
      _loadStats();
    }
  }

  Future<void> _loadStats() async {
    final records = widget.initialRecords == null
        ? await widget.progressService.loadRecords()
        : _records;
    final checklistIds = widget.initialCompletedChecklistIds == null
        ? await widget.checklistService.loadCompletedIds()
        : _completedChecklistIds;
    if (!mounted) return;
    setState(() {
      _records = records;
      _completedChecklistIds = checklistIds;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final accuracy = ProgressService.computeOverallAccuracy(_records);
    final weeklyStats = ProgressService.buildWeeklyStats(_records);
    final totalLessons = ChecklistService.defaultItems
        .where((i) => i.kind == ChecklistKind.lesson)
        .length;
    final completedLessons = ChecklistService.defaultItems
        .where((i) =>
            i.kind == ChecklistKind.lesson &&
            _completedChecklistIds.contains(i.id))
        .length;
    final badges = AchievementService.evaluate(
      completedLessons: completedLessons,
      records: _records,
    );
    final unlockedBadges = badges.where((b) => b.isUnlocked).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Progress'),
        actions: [
          IconButton(
            tooltip: 'Refresh progress',
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _loadStats,
          ),
        ],
      ),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          Row(
            children: [
              Expanded(
                child: _MetricCard(
                  label: 'Lessons Done',
                  value: '$completedLessons/$totalLessons',
                  icon: Icons.menu_book_rounded,
                  color: colors.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _MetricCard(
                  label: 'Accuracy',
                  value: '$accuracy%',
                  icon: Icons.track_changes_rounded,
                  color: colors.secondary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _MetricCard(
                  label: 'Sessions',
                  value: '${_records.length}',
                  icon: Icons.history_rounded,
                  color: colors.tertiary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          WeeklyProgressChart(stats: weeklyStats),
          const SizedBox(height: AppSpacing.md),
          Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () async {
                await Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const LearningChecklistScreen(),
                  ),
                );
                _loadStats();
              },
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: colors.secondaryContainer,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        Icons.checklist_rounded,
                        color: colors.secondary,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Learning Checklist',
                            style: textTheme.titleMedium,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${_completedChecklistIds.length} of ${ChecklistService.defaultItems.length} items completed.',
                            style: textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: colors.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => AchievementsScreen(
                      completedLessons: completedLessons,
                      records: _records,
                    ),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: colors.tertiaryContainer,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        Icons.emoji_events_rounded,
                        color: colors.tertiary,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Achievements & Badges',
                            style: textTheme.titleMedium,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '$unlockedBadges of ${badges.length} badges unlocked.',
                            style: textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: colors.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Recent Practice Scores', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          if (_records.isEmpty)
            AskoraCard(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                children: [
                  Icon(
                    Icons.insights_outlined,
                    size: 36,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text('No practice scores yet', style: textTheme.titleSmall),
                  const SizedBox(height: 4),
                  Text(
                    'Finish a session from the Practice tab to track your scores and accuracy here.',
                    textAlign: TextAlign.center,
                    style: textTheme.bodySmall,
                  ),
                ],
              ),
            )
          else
            ..._records.take(10).map((record) {
              final pct = record.accuracyPercent;
              final scoreColor = pct >= 80
                  ? colors.secondary
                  : pct >= 50
                      ? colors.tertiary
                      : colors.primary;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: scoreColor.withValues(alpha: 0.14),
                      child: Text(
                        '$pct%',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: scoreColor,
                        ),
                      ),
                    ),
                    title: Text(
                      record.topicLabel,
                      style: textTheme.titleSmall,
                    ),
                    subtitle: Text(
                      '${record.difficultyLabel} • ${record.correctAnswers}/${record.totalQuestions} correct',
                      style: textTheme.bodySmall,
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AskoraCard(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 6),
          Text(value, style: textTheme.titleLarge?.copyWith(color: color)),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: textTheme.labelSmall,
          ),
        ],
      ),
    );
  }
}
