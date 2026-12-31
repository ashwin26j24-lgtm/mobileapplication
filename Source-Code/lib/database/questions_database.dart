import '../models/models.dart';
import 'question_bank_communication.dart';
import 'question_bank_grammar.dart';
import 'question_bank_prepositions.dart';
import 'question_bank_questions.dart';

/// Offline English learning questions database containing 105 curated items
/// across grammar, prepositions, question formation, and communication.
abstract final class QuestionsDatabase {
  static const List<PracticeQuestion> all = [
    ...grammarQuestionBank,
    ...prepositionQuestionBank,
    ...questionFormationBank,
    ...communicationQuestionBank,
  ];

  static int get count => all.length;

  static List<PracticeQuestion> byTopic(String topicId) {
    if (topicId == 'all') return all;
    return all.where((q) => q.topicId == topicId).toList();
  }

  static List<PracticeQuestion> byDifficulty(DifficultyLevel difficulty) {
    return all.where((q) => q.difficulty == difficulty).toList();
  }

  static List<PracticeQuestion> search(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return all;
    return all.where((q) {
      return q.prompt.toLowerCase().contains(normalized) ||
          q.explanation.toLowerCase().contains(normalized) ||
          q.topicLabel.toLowerCase().contains(normalized);
    }).toList();
  }
}
