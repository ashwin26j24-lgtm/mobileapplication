import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../theme/theme.dart';

/// Displays an earned or locked Askora achievement badge with progress hint.
class AchievementBadgeCard extends StatelessWidget {
  const AchievementBadgeCard({
    super.key,
    required this.badge,
  });

  final AchievementBadge badge;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final Color accent;
    final Color bg;
    if (!badge.isUnlocked) {
      accent = colors.onSurfaceVariant;
      bg = colors.surfaceContainerHighest.withValues(alpha: 0.6);
    } else {
      switch (badge.category) {
        case BadgeCategory.lessons:
          accent = colors.primary;
          bg = colors.primaryContainer;
        case BadgeCategory.scores:
          accent = colors.tertiary;
          bg = colors.tertiaryContainer;
        case BadgeCategory.streaks:
          accent = colors.secondary;
          bg = colors.secondaryContainer;
      }
    }

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        side: BorderSide(
          color: badge.isUnlocked ? accent.withValues(alpha: 0.45) : colors.outline,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: bg,
                shape: BoxShape.circle,
              ),
              child: Icon(
                badge.isUnlocked ? badge.icon : Icons.lock_outline_rounded,
                color: accent,
                size: 26,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(badge.title, style: textTheme.titleSmall),
                      ),
                      if (badge.isUnlocked)
                        Icon(
                          Icons.verified_rounded,
                          size: 18,
                          color: accent,
                        ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(badge.description, style: textTheme.bodySmall),
                  const SizedBox(height: 6),
                  Text(
                    badge.isUnlocked
                        ? '${badge.category.label} • Unlocked'
                        : '${badge.category.label} • ${badge.progressLabel}',
                    style: textTheme.labelSmall?.copyWith(color: accent),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
