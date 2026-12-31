import 'package:material_ui/material_ui.dart';

/// Represents a category of offline English learning materials in Askora.
class LearningCategory {
  const LearningCategory({
    required this.id,
    required this.number,
    required this.title,
    required this.subtitle,
    required this.levelLabel,
    required this.lessonCount,
    required this.icon,
    required this.accentColor,
    required this.keyTopics,
  });

  final String id;
  final int number;
  final String title;
  final String subtitle;
  final String levelLabel;
  final int lessonCount;
  final IconData icon;
  final Color accentColor;
  final List<String> keyTopics;

  String get formattedNumber => number.toString().padLeft(2, '0');
}
