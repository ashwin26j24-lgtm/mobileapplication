import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../theme/theme.dart';

/// Card displaying one English learning category in Askora.
class LearningCategoryCard extends StatelessWidget {
  const LearningCategoryCard({
    super.key,
    required this.category,
    required this.onTap,
    this.isBookmarked = false,
    this.onToggleBookmark,
    this.secondaryTitle,
    this.secondaryNote,
  });

  final LearningCategory category;
  final VoidCallback onTap;
  final bool isBookmarked;
  final VoidCallback? onToggleBookmark;
  final String? secondaryTitle;
  final String? secondaryNote;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark && category.accentColor == AppColors.indigo
        ? AppColors.indigoLight
        : category.accentColor;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: isDark ? 0.24 : 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(category.icon, size: 22, color: accent),
                    const SizedBox(height: 1),
                    Text(
                      category.formattedNumber,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: accent,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(category.title, style: textTheme.titleSmall),
                    if (secondaryTitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        secondaryTitle!,
                        style: textTheme.labelMedium?.copyWith(color: accent),
                      ),
                    ],
                    const SizedBox(height: 3),
                    Text(
                      secondaryNote ?? category.subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall,
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(
                              AppSpacing.pillRadius,
                            ),
                          ),
                          child: Text(
                            category.levelLabel,
                            style: textTheme.labelSmall?.copyWith(color: accent),
                          ),
                        ),
                        Text(
                          '${category.lessonCount} lessons',
                          style: textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              if (onToggleBookmark != null)
                IconButton(
                  tooltip: isBookmarked ? 'Remove bookmark' : 'Save bookmark',
                  icon: Icon(
                    isBookmarked
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    color: isBookmarked ? accent : colors.onSurfaceVariant,
                  ),
                  onPressed: onToggleBookmark,
                )
              else
                Icon(Icons.chevron_right_rounded, color: colors.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}
