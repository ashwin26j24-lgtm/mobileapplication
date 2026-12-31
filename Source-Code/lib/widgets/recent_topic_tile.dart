import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../theme/theme.dart';

/// Displays a single recent topic row with category and progress indicator.
class RecentTopicTile extends StatelessWidget {
  const RecentTopicTile({
    super.key,
    required this.topic,
    this.onTap,
  });

  final RecentTopic topic;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final percent = (topic.progress.clamp(0.0, 1.0) * 100).round();

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Text(
                  '$percent%',
                  style: textTheme.labelMedium?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(topic.title, style: textTheme.titleSmall),
                    const SizedBox(height: 2),
                    Text(
                      '${topic.category} • ${topic.statusLabel}',
                      style: textTheme.bodySmall,
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppSpacing.pillRadius),
                      child: LinearProgressIndicator(
                        value: topic.progress.clamp(0.0, 1.0),
                        minHeight: 4,
                        backgroundColor: colors.outline.withValues(alpha: 0.4),
                        valueColor: AlwaysStoppedAnimation<Color>(colors.secondary),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Icon(Icons.chevron_right_rounded, color: colors.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}
