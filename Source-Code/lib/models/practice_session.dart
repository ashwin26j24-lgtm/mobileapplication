/// Difficulty tiers available before starting an Askora practice session.
enum DifficultyLevel {
  beginner('Beginner'),
  intermediate('Intermediate'),
  advanced('Advanced');

  const DifficultyLevel(this.label);

  final String label;
}

/// Topic descriptor shown in the practice session setup picker.
class PracticeTopicOption {
  const PracticeTopicOption({
    required this.id,
    required this.label,
  });

  final String id;
  final String label;
}

/// One multiple-choice practice item tagged by topic and difficulty.
class PracticeQuestion {
  const PracticeQuestion({
    required this.id,
    required this.topicId,
    required this.topicLabel,
    required this.difficulty,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final String topicId;
  final String topicLabel;
  final DifficultyLevel difficulty;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

/// Selected configuration passed from setup into an active practice session.
class PracticeConfig {
  const PracticeConfig({
    required this.topicId,
    required this.difficulty,
    required this.questionCount,
  });

  final String topicId;
  final DifficultyLevel difficulty;
  final int questionCount;
}
