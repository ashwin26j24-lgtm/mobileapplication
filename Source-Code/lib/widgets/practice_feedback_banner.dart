import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

/// Displays immediate answer correctness and explanation after a selection.
class PracticeFeedbackBanner extends StatelessWidget {
  const PracticeFeedbackBanner({
    super.key,
    required this.isCorrect,
    required this.explanation,
    this.correctAnswerText,
  });

  final bool isCorrect;
  final String explanation;
  final String? correctAnswerText;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final accent = isCorrect ? colors.secondary : colors.error;
    final bg = isCorrect
        ? colors.secondaryContainer
        : colors.errorContainer.withValues(alpha: 0.6);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius - 4),
        border: Border.all(color: accent.withValues(alpha: 0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isCorrect ? Icons.check_circle_rounded : Icons.info_rounded,
            color: accent,
            size: 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isCorrect ? 'Correct Answer!' : 'Not Quite Right',
                  style: textTheme.titleSmall?.copyWith(color: accent),
                ),
                if (!isCorrect && correctAnswerText != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Correct: $correctAnswerText',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onSurface,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
                const SizedBox(height: 4),
                Text(
                  explanation,
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
