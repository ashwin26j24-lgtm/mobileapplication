/// Pairs a statement with its properly formed English question.
class QuestionExample {
  const QuestionExample({
    required this.statement,
    required this.question,
    required this.note,
  });

  final String statement;
  final String question;
  final String note;
}

/// Teaches one core English question-formation pattern.
class QuestionPattern {
  const QuestionPattern({
    required this.id,
    required this.title,
    required this.formula,
    required this.explanation,
    required this.examples,
  });

  final String id;
  final String title;
  final String formula;
  final String explanation;
  final List<QuestionExample> examples;
}

/// Interactive multiple-choice exercise for English question formation.
class QuestionExercise {
  const QuestionExercise({
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}
