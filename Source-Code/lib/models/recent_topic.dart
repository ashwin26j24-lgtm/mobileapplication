/// Represents a recently opened or recommended topic on the Home dashboard.
class RecentTopic {
  const RecentTopic({
    required this.id,
    required this.title,
    required this.category,
    required this.progress,
    required this.statusLabel,
  });

  final String id;
  final String title;
  final String category;
  final double progress;
  final String statusLabel;
}
