/// Stores one completed offline practice session score.
class PracticeRecord {
  const PracticeRecord({
    required this.id,
    required this.topicLabel,
    required this.difficultyLabel,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.completedAtIso,
  });

  factory PracticeRecord.fromMap(Map<String, dynamic> map) {
    return PracticeRecord(
      id: map['id'] as String? ?? '',
      topicLabel: map['topicLabel'] as String? ?? 'Practice',
      difficultyLabel: map['difficultyLabel'] as String? ?? 'Beginner',
      correctAnswers: map['correctAnswers'] as int? ?? 0,
      totalQuestions: map['totalQuestions'] as int? ?? 1,
      completedAtIso: map['completedAtIso'] as String? ?? '',
    );
  }

  final String id;
  final String topicLabel;
  final String difficultyLabel;
  final int correctAnswers;
  final int totalQuestions;
  final String completedAtIso;

  int get accuracyPercent {
    if (totalQuestions <= 0) return 0;
    return ((correctAnswers / totalQuestions) * 100).round();
  }

  DateTime? get completedAt => DateTime.tryParse(completedAtIso);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'topicLabel': topicLabel,
      'difficultyLabel': difficultyLabel,
      'correctAnswers': correctAnswers,
      'totalQuestions': totalQuestions,
      'completedAtIso': completedAtIso,
    };
  }
}

/// Aggregated activity count for a single day inside the weekly chart.
class WeeklyDayStat {
  const WeeklyDayStat({
    required this.dayLabel,
    required this.count,
    required this.isToday,
  });

  final String dayLabel;
  final int count;
  final bool isToday;
}
