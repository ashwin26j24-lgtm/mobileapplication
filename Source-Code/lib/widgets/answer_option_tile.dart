import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

/// Selectable answer card with A/B/C letter badge and immediate state styling.
class AnswerOptionTile extends StatelessWidget {
  const AnswerOptionTile({
    super.key,
    required this.index,
    required this.label,
    required this.isAnswered,
    required this.isSelected,
    required this.isCorrectOption,
    required this.onTap,
  });

  final int index;
  final String label;
  final bool isAnswered;
  final bool isSelected;
  final bool isCorrectOption;
  final VoidCallback onTap;

  String get _letter => String.fromCharCode(65 + index);

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    Color borderColor = colors.outline;
    Color backgroundColor = colors.surface;
    Color badgeColor = colors.primaryContainer;
    Color badgeTextColor = colors.primary;
    Widget? trailing;

    if (isAnswered) {
      if (isCorrectOption) {
        borderColor = colors.secondary;
        backgroundColor = colors.secondaryContainer;
        badgeColor = colors.secondary;
        badgeTextColor = colors.onSecondary;
        trailing = Icon(Icons.check_circle_rounded, color: colors.secondary);
      } else if (isSelected) {
        borderColor = colors.error;
        backgroundColor = colors.errorContainer.withValues(alpha: 0.55);
        badgeColor = colors.error;
        badgeTextColor = colors.onError;
        trailing = Icon(Icons.cancel_rounded, color: colors.error);
      }
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppSpacing.buttonRadius),
        border: Border.all(
          color: borderColor,
          width: isAnswered && (isCorrectOption || isSelected) ? 1.8 : 1.0,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppSpacing.buttonRadius),
          onTap: isAnswered ? null : onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: badgeColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _letter,
                    style: textTheme.labelMedium?.copyWith(
                      color: badgeTextColor,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colors.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (trailing != null) ...[
                  const SizedBox(width: 8),
                  trailing,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
