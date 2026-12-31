/// Distinguishes lesson checklist items from practice activity items.
enum ChecklistKind {
  lesson('Lesson'),
  activity('Activity');

  const ChecklistKind(this.label);

  final String label;
}

/// Represents one checkable lesson or practice activity in Askora.
class ChecklistItem {
  const ChecklistItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.kind,
    this.completed = false,
  });

  final String id;
  final String title;
  final String subtitle;
  final ChecklistKind kind;
  final bool completed;

  ChecklistItem copyWith({bool? completed}) {
    return ChecklistItem(
      id: id,
      title: title,
      subtitle: subtitle,
      kind: kind,
      completed: completed ?? this.completed,
    );
  }
}
