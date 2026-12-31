import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../services/services.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';

/// Displays all Askora achievement badges earned from lessons, scores, and streaks.
class AchievementsScreen extends StatefulWidget {
  const AchievementsScreen({
    super.key,
    required this.completedLessons,
    required this.records,
  });

  final int completedLessons;
  final List<PracticeRecord> records;

  @override
  State<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends State<AchievementsScreen> {
  BadgeCategory? _filter;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final allBadges = AchievementService.evaluate(
      completedLessons: widget.completedLessons,
      records: widget.records,
    );
    final unlockedCount = allBadges.where((b) => b.isUnlocked).length;
    final streak = AchievementService.computeStreakDays(widget.records);
    final ratio = allBadges.isNotEmpty ? unlockedCount / allBadges.length : 0.0;

    final visible = _filter == null
        ? allBadges
        : allBadges.where((b) => b.category == _filter).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Achievements')),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.indigo, AppColors.indigoDark],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.emoji_events_rounded,
                      color: AppColors.amberSoft,
                      size: 30,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        '$unlockedCount of ${allBadges.length} Badges Unlocked',
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppSpacing.pillRadius),
                  child: LinearProgressIndicator(
                    value: ratio,
                    minHeight: 7,
                    backgroundColor: const Color(0x33FFFFFF),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppColors.tealLight,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Current streak: $streak day${streak == 1 ? '' : 's'}',
                  style: TextStyle(
                    color: AppColors.white.withValues(alpha: 0.85),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              ChoiceChip(
                label: const Text('All'),
                selected: _filter == null,
                onSelected: (_) => setState(() => _filter = null),
              ),
              ...BadgeCategory.values.map(
                (category) => ChoiceChip(
                  label: Text(category.label),
                  selected: _filter == category,
                  onSelected: (_) => setState(() => _filter = category),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          ...visible.map(
            (badge) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AchievementBadgeCard(badge: badge),
            ),
          ),
          if (visible.isEmpty)
            AskoraCard(
              child: Text(
                'No badges in this category.',
                style: textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
