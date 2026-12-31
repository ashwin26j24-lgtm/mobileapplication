/// Summary metrics for the learner's offline progress on the Home dashboard.
class LearningProgressSummary {
  const LearningProgressSummary({
    required this.completedLessons,
    required this.totalLessons,
    required this.streakDays,
    required this.practiceSessions,
  });

  final int completedLessons;
  final int totalLessons;
  final int streakDays;
  final int practiceSessions;

  double get completionRatio {
    if (totalLessons <= 0) return 0;
    return (completedLessons / totalLessons).clamp(0.0, 1.0);
  }

  int get completionPercent => (completionRatio * 100).round();

  static const LearningProgressSummary initial = LearningProgressSummary(
    completedLessons: 0,
    totalLessons: 12,
    streakDays: 0,
    practiceSessions: 0,
  );
}
