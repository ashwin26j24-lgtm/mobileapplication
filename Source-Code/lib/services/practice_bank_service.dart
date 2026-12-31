import '../database/database.dart';
import '../models/models.dart';

/// Builds filtered offline practice sessions from the 105-question database.
class PracticeBankService {
  const PracticeBankService();

  static const List<PracticeTopicOption> topics = [
    PracticeTopicOption(id: 'all', label: 'All Topics'),
    PracticeTopicOption(id: 'telephone', label: 'Telephone'),
    PracticeTopicOption(id: 'questions', label: 'Questions'),
    PracticeTopicOption(id: 'prepositions', label: 'Prepositions'),
    PracticeTopicOption(id: 'grammar', label: 'Grammar & Style'),
  ];

  static const List<int> sessionSizes = [5, 10, 15];

  static List<PracticeQuestion> get questions => QuestionsDatabase.all;

  String topicLabelFor(String topicId) {
    for (final topic in topics) {
      if (topic.id == topicId) return topic.label;
    }
    return 'All Topics';
  }

  List<PracticeQuestion> buildSession(PracticeConfig config) {
    final topicMatches = QuestionsDatabase.byTopic(config.topicId);

    final exactMatches = topicMatches
        .where((q) => q.difficulty == config.difficulty)
        .toList();
    final remainingTopic = topicMatches
        .where((q) => q.difficulty != config.difficulty)
        .toList();
    final fallbackPool = QuestionsDatabase.all
        .where((q) => !topicMatches.contains(q))
        .toList();

    final combined = <PracticeQuestion>[
      ...exactMatches,
      ...remainingTopic,
      ...fallbackPool,
    ];

    return combined.take(config.questionCount).toList();
  }
}
