import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../theme/theme.dart';
import 'askora_card.dart';

/// Compact summary card showing Askora learning progress metrics.
class LearningProgressCard extends StatelessWidget {
  const LearningProgressCard({
    super.key,
    required this.summary,
    this.completedDailyCount = 0,
    this.totalDailyCount = 0,
    this.onViewProgress,
  });

  final LearningProgressSummary summary;
  final int completedDailyCount;
  final int totalDailyCount;
  final VoidCallback? onViewProgress;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AskoraCard(
      padding: const EdgeInsets.all(AppSpacing.md + 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Learning Progress', style: textTheme.titleMedium),
              const Spacer(),
              if (onViewProgress != null)
                TextButton(
                  onPressed: onViewProgress,
                  child: const Text('Details'),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.pillRadius),
            child: LinearProgressIndicator(
              value: summary.completionRatio,
              minHeight: 8,
              backgroundColor: colors.primaryContainer,
              valueColor: AlwaysStoppedAnimation<Color>(colors.primary),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            '${summary.completedLessons} of ${summary.totalLessons} lessons completed (${summary.completionPercent}%)',
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: _StatBox(
                  label: 'Daily Done',
                  value: '$completedDailyCount/$totalDailyCount',
                  color: colors.secondary,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _StatBox(
                  label: 'Streak',
                  value: '${summary.streakDays}d',
                  color: colors.tertiary,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _StatBox(
                  label: 'Practice',
                  value: '${summary.practiceSessions}',
                  color: colors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  const _StatBox({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.outline.withValues(alpha: 0.4)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: textTheme.titleMedium?.copyWith(color: color),
          ),
          const SizedBox(height: 2),
          Text(label, style: textTheme.labelSmall),
        ],
      ),
    );
  }
}
