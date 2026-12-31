/// One preposition rule with usage explanation and example sentence.
class PrepositionRule {
  const PrepositionRule({
    required this.word,
    required this.usage,
    required this.example,
  });

  final String word;
  final String usage;
  final String example;
}

/// Groups related prepositions (time, place, direction, collocations).
class PrepositionGroup {
  const PrepositionGroup({
    required this.id,
    required this.title,
    required this.summary,
    required this.rules,
  });

  final String id;
  final String title;
  final String summary;
  final List<PrepositionRule> rules;
}

/// Interactive fill-in-the-blank preposition exercise.
class PrepositionExercise {
  const PrepositionExercise({
    required this.sentence,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String sentence;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}
