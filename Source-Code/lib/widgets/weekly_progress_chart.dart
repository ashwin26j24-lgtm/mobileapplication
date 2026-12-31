import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../theme/theme.dart';
import 'askora_card.dart';

/// Compact 7-day offline bar chart displaying weekly practice activity.
class WeeklyProgressChart extends StatelessWidget {
  const WeeklyProgressChart({
    super.key,
    required this.stats,
  });

  final List<WeeklyDayStat> stats;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    var maxCount = 1;
    for (final stat in stats) {
      if (stat.count > maxCount) maxCount = stat.count;
    }

    return AskoraCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Weekly Progress', style: textTheme.titleMedium),
              const Spacer(),
              Text('Last 7 days', style: textTheme.labelSmall),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            height: 112,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: stats.map((stat) {
                final ratio = stat.count / maxCount;
                final barHeight = stat.count == 0 ? 8.0 : (ratio * 68).clamp(16.0, 68.0);
                final barColor = stat.isToday
                    ? colors.primary
                    : stat.count > 0
                        ? colors.secondary
                        : colors.outline.withValues(alpha: 0.45);

                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        '${stat.count}',
                        style: textTheme.labelSmall?.copyWith(
                          color: stat.isToday
                              ? colors.primary
                              : colors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 4),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 280),
                        width: 20,
                        height: barHeight,
                        decoration: BoxDecoration(
                          color: barColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        stat.dayLabel,
                        style: textTheme.labelSmall?.copyWith(
                          color: stat.isToday
                              ? colors.primary
                              : colors.onSurfaceVariant,
                          fontWeight:
                              stat.isToday ? FontWeight.w800 : FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
