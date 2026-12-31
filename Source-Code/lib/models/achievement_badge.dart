import 'package:material_ui/material_ui.dart';

/// Groups achievement badges by how they are earned.
enum BadgeCategory {
  lessons('Lessons'),
  scores('High Scores'),
  streaks('Streaks');

  const BadgeCategory(this.label);

  final String label;
}

/// Represents a single unlockable achievement badge in Askora.
class AchievementBadge {
  const AchievementBadge({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.icon,
    required this.isUnlocked,
    required this.progressLabel,
  });

  final String id;
  final String title;
  final String description;
  final BadgeCategory category;
  final IconData icon;
  final bool isUnlocked;
  final String progressLabel;
}
