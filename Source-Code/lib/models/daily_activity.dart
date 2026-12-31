import 'package:material_ui/material_ui.dart';

/// Represents a daily learning or communication activity on the Home dashboard.
class DailyActivity {
  const DailyActivity({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.durationLabel,
    required this.icon,
    this.completed = false,
  });

  final String id;
  final String title;
  final String subtitle;
  final String durationLabel;
  final IconData icon;
  final bool completed;

  DailyActivity copyWith({bool? completed}) {
    return DailyActivity(
      id: id,
      title: title,
      subtitle: subtitle,
      durationLabel: durationLabel,
      icon: icon,
      completed: completed ?? this.completed,
    );
  }

  static const List<DailyActivity> defaults = [
    DailyActivity(
      id: 'daily-reading',
      title: 'Quick Concept Read',
      subtitle: 'Review one core lesson card from Learning Materials.',
      durationLabel: '5 min',
      icon: Icons.menu_book_outlined,
    ),
    DailyActivity(
      id: 'daily-speaking',
      title: 'Communication Prompt',
      subtitle: 'Practice answering an everyday conversation question.',
      durationLabel: '4 min',
      icon: Icons.forum_outlined,
    ),
    DailyActivity(
      id: 'daily-recap',
      title: 'End-of-Day Recap',
      subtitle: 'Note one takeaway and plan tomorrow’s focus.',
      durationLabel: '2 min',
      icon: Icons.edit_note_outlined,
    ),
  ];
}
