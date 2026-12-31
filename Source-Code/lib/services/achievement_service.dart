import 'package:material_ui/material_ui.dart';

import '../models/models.dart';

/// Evaluates earned achievement badges from completed lessons, scores, and streaks.
abstract final class AchievementService {
  static int computeStreakDays(
    List<PracticeRecord> records, {
    DateTime? now,
  }) {
    if (records.isEmpty) return 0;
    final reference = now ?? DateTime.now();
    final activeDates = <DateTime>{};
    for (final record in records) {
      final dt = record.completedAt;
      if (dt != null) {
        activeDates.add(DateTime(dt.year, dt.month, dt.day));
      }
    }
    if (activeDates.isEmpty) return 0;

    var cursor = DateTime(reference.year, reference.month, reference.day);
    if (!activeDates.contains(cursor)) {
      final yesterday = cursor.subtract(const Duration(days: 1));
      if (!activeDates.contains(yesterday)) return 0;
      cursor = yesterday;
    }

    var streak = 0;
    while (activeDates.contains(cursor)) {
      streak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }

  static List<AchievementBadge> evaluate({
    required int completedLessons,
    required List<PracticeRecord> records,
    DateTime? now,
  }) {
    final streak = computeStreakDays(records, now: now);
    final sessions = records.length;
    var bestPercent = 0;
    for (final record in records) {
      if (record.accuracyPercent > bestPercent) {
        bestPercent = record.accuracyPercent;
      }
    }

    return [
      AchievementBadge(
        id: 'badge-first-lesson',
        title: 'First Step',
        description: 'Complete your first English lesson.',
        category: BadgeCategory.lessons,
        icon: Icons.flag_rounded,
        isUnlocked: completedLessons >= 1,
        progressLabel: '${completedLessons.clamp(0, 1)}/1 lesson',
      ),
      AchievementBadge(
        id: 'badge-steady-reader',
        title: 'Steady Reader',
        description: 'Complete 4 lessons from the checklist.',
        category: BadgeCategory.lessons,
        icon: Icons.menu_book_rounded,
        isUnlocked: completedLessons >= 4,
        progressLabel: '${completedLessons.clamp(0, 4)}/4 lessons',
      ),
      AchievementBadge(
        id: 'badge-askora-scholar',
        title: 'Askora Scholar',
        description: 'Complete all 8 core English lessons.',
        category: BadgeCategory.lessons,
        icon: Icons.school_rounded,
        isUnlocked: completedLessons >= 8,
        progressLabel: '${completedLessons.clamp(0, 8)}/8 lessons',
      ),
      AchievementBadge(
        id: 'badge-first-quiz',
        title: 'Practice Starter',
        description: 'Finish your first interactive practice session.',
        category: BadgeCategory.scores,
        icon: Icons.play_circle_outline_rounded,
        isUnlocked: sessions >= 1,
        progressLabel: '${sessions.clamp(0, 1)}/1 session',
      ),
      AchievementBadge(
        id: 'badge-sharp-scorer',
        title: 'High Scorer',
        description: 'Score 80% or higher in a practice session.',
        category: BadgeCategory.scores,
        icon: Icons.star_rounded,
        isUnlocked: bestPercent >= 80,
        progressLabel: 'Best: $bestPercent% (target 80%)',
      ),
      AchievementBadge(
        id: 'badge-perfect-score',
        title: 'Perfect Round',
        description: 'Achieve 100% accuracy in a practice session.',
        category: BadgeCategory.scores,
        icon: Icons.workspace_premium_rounded,
        isUnlocked: bestPercent >= 100,
        progressLabel: 'Best: $bestPercent% (target 100%)',
      ),
      AchievementBadge(
        id: 'badge-streak-3',
        title: '3-Day Momentum',
        description: 'Practice on 3 consecutive days.',
        category: BadgeCategory.streaks,
        icon: Icons.local_fire_department_rounded,
        isUnlocked: streak >= 3,
        progressLabel: '${streak.clamp(0, 3)}/3 days',
      ),
      AchievementBadge(
        id: 'badge-streak-7',
        title: '7-Day Champion',
        description: 'Maintain a full 7-day learning streak.',
        category: BadgeCategory.streaks,
        icon: Icons.emoji_events_rounded,
        isUnlocked: streak >= 7,
        progressLabel: '${streak.clamp(0, 7)}/7 days',
      ),
    ];
  }
}
