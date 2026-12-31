import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';

/// Displays an offline communication lesson with explanation, examples, and phrases.
class LessonDetailScreen extends StatefulWidget {
  const LessonDetailScreen({
    super.key,
    required this.category,
    required this.lesson,
    this.initialBookmarked = false,
    this.onToggleBookmark,
  });

  final LearningCategory category;
  final CommunicationLesson lesson;
  final bool initialBookmarked;
  final VoidCallback? onToggleBookmark;

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen> {
  late bool _isBookmarked;

  @override
  void initState() {
    super.initState();
    _isBookmarked = widget.initialBookmarked;
  }

  void _handleToggleBookmark() {
    setState(() => _isBookmarked = !_isBookmarked);
    widget.onToggleBookmark?.call();
  }

  void _copyPhrase(BuildContext context, String phrase) {
    Clipboard.setData(ClipboardData(text: phrase));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Useful phrase copied.'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final category = widget.category;
    final lesson = widget.lesson;
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark && category.accentColor == AppColors.indigo
        ? AppColors.indigoLight
        : category.accentColor;

    return Scaffold(
      appBar: AppBar(
        title: Text(category.title),
        actions: [
          if (widget.onToggleBookmark != null)
            IconButton(
              tooltip: _isBookmarked ? 'Remove bookmark' : 'Save bookmark',
              icon: Icon(
                _isBookmarked
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                color: _isBookmarked ? accent : null,
              ),
              onPressed: _handleToggleBookmark,
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          Text(
            'CATEGORY ${category.formattedNumber} • ${lesson.durationLabel.toUpperCase()}',
            style: textTheme.labelSmall?.copyWith(
              color: accent,
              letterSpacing: 0.9,
            ),
          ),
          const SizedBox(height: 6),
          Text(lesson.title, style: textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text(lesson.summary, style: textTheme.bodyMedium),
          const SizedBox(height: AppSpacing.lg),
          // Explanation
          AskoraCard(
            padding: const EdgeInsets.all(AppSpacing.md + 2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.lightbulb_outline_rounded, color: accent, size: 20),
                    const SizedBox(width: 8),
                    Text('Explanation', style: textTheme.titleMedium),
                  ],
                ),
                const SizedBox(height: 10),
                Text(lesson.explanation, style: textTheme.bodyLarge),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          // Examples
          Text('Real-Life Examples', style: textTheme.titleMedium),
          const SizedBox(height: 12),
          ...lesson.examples.map(
            (example) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: AskoraCard(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      example.contextLabel.toUpperCase(),
                      style: textTheme.labelSmall?.copyWith(
                        color: colors.primary,
                        letterSpacing: 0.7,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _ExampleBox(
                      label: 'Instead of',
                      text: example.beforeText,
                      icon: Icons.close_rounded,
                      background: colors.errorContainer.withValues(alpha: 0.55),
                      accent: colors.error,
                    ),
                    const SizedBox(height: 8),
                    _ExampleBox(
                      label: 'Try saying',
                      text: example.afterText,
                      icon: Icons.check_rounded,
                      background: colors.secondaryContainer,
                      accent: colors.secondary,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Why it works: ${example.explanation}',
                      style: textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          // Useful Phrases
          Text('Useful Phrases', style: textTheme.titleMedium),
          const SizedBox(height: 10),
          ...lesson.usefulPhrases.map(
            (phrase) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: ListTile(
                  leading: Icon(Icons.format_quote_rounded, color: accent),
                  title: Text(
                    phrase,
                    style: textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: IconButton(
                    tooltip: 'Copy phrase',
                    icon: const Icon(Icons.copy_rounded, size: 20),
                    onPressed: () => _copyPhrase(context, phrase),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ExampleBox extends StatelessWidget {
  const _ExampleBox({
    required this.label,
    required this.text,
    required this.icon,
    required this.background,
    required this.accent,
  });

  final String label;
  final String text;
  final IconData icon;
  final Color background;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: accent),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: accent,
                  ),
                ),
                const SizedBox(height: 2),
                Text(text, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
