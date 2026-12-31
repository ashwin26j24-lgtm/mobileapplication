/// Concrete before-and-after example inside a communication lesson.
class LessonExample {
  const LessonExample({
    required this.contextLabel,
    required this.beforeText,
    required this.afterText,
    required this.explanation,
  });

  final String contextLabel;
  final String beforeText;
  final String afterText;
  final String explanation;
}

/// Offline communication lesson with explanation, examples, and useful phrases.
class CommunicationLesson {
  const CommunicationLesson({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.summary,
    required this.durationLabel,
    required this.explanation,
    required this.examples,
    required this.usefulPhrases,
  });

  final String id;
  final String categoryId;
  final String title;
  final String summary;
  final String durationLabel;
  final String explanation;
  final List<LessonExample> examples;
  final List<String> usefulPhrases;
}
