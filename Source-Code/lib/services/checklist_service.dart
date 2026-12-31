import 'package:shared_preferences/shared_preferences.dart';

import '../models/models.dart';

/// Offline service managing Askora's lesson and activity completion checklists.
class ChecklistService {
  const ChecklistService();

  static const String _completedKey = 'askora_checklist_done_v1';

  static const List<ChecklistItem> defaultItems = [
    // Lessons
    ChecklistItem(
      id: 'chk-lesson-grammar',
      title: 'Grammar Essentials',
      subtitle: 'Clear sentences and verb tenses.',
      kind: ChecklistKind.lesson,
    ),
    ChecklistItem(
      id: 'chk-lesson-vocabulary',
      title: 'Vocabulary Builder',
      subtitle: 'Replace vague words with precise terms.',
      kind: ChecklistKind.lesson,
    ),
    ChecklistItem(
      id: 'chk-lesson-speaking',
      title: 'Speaking & Pronunciation',
      subtitle: 'Pacing, word stress, and natural pauses.',
      kind: ChecklistKind.lesson,
    ),
    ChecklistItem(
      id: 'chk-lesson-listening',
      title: 'Listening Comprehension',
      subtitle: 'Active listening and clarifying questions.',
      kind: ChecklistKind.lesson,
    ),
    ChecklistItem(
      id: 'chk-lesson-reading',
      title: 'Reading Skills',
      subtitle: 'Summarize core takeaways concisely.',
      kind: ChecklistKind.lesson,
    ),
    ChecklistItem(
      id: 'chk-lesson-writing',
      title: 'Writing & Emails',
      subtitle: 'Polite, structured professional emails.',
      kind: ChecklistKind.lesson,
    ),
    ChecklistItem(
      id: 'chk-lesson-idioms',
      title: 'Idioms & Phrasal Verbs',
      subtitle: 'Natural everyday expressions.',
      kind: ChecklistKind.lesson,
    ),
    ChecklistItem(
      id: 'chk-lesson-workplace',
      title: 'Workplace & Interviews',
      subtitle: 'Confident 30-second self-introductions.',
      kind: ChecklistKind.lesson,
    ),
    // Activities
    ChecklistItem(
      id: 'chk-act-telephone',
      title: 'Telephone Conversation Drill',
      subtitle: 'Complete one call dialogue practice.',
      kind: ChecklistKind.activity,
    ),
    ChecklistItem(
      id: 'chk-act-questions',
      title: 'Question Formation Exercises',
      subtitle: 'Practice Yes/No, WH-, and tag questions.',
      kind: ChecklistKind.activity,
    ),
    ChecklistItem(
      id: 'chk-act-prepositions',
      title: 'Preposition Fill-in Drills',
      subtitle: 'Master in, on, at, and fixed pairs.',
      kind: ChecklistKind.activity,
    ),
    ChecklistItem(
      id: 'chk-act-fillblank',
      title: 'Fill in the Blanks',
      subtitle: 'Complete all four typed prompts.',
      kind: ChecklistKind.activity,
    ),
    ChecklistItem(
      id: 'chk-act-matching',
      title: 'Matching Pairs',
      subtitle: 'Connect phrases with their meanings.',
      kind: ChecklistKind.activity,
    ),
    ChecklistItem(
      id: 'chk-act-correction',
      title: 'Sentence Correction',
      subtitle: 'Rewrite common grammar errors accurately.',
      kind: ChecklistKind.activity,
    ),
  ];

  Future<Set<String>> loadCompletedIds() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return (prefs.getStringList(_completedKey) ?? const []).toSet();
    } catch (_) {
      return <String>{};
    }
  }

  Future<void> saveCompletedIds(Set<String> ids) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_completedKey, ids.toList());
    } catch (_) {
      // Ignore storage errors when no platform plugin channel is active.
    }
  }

  Future<void> clearCompletedIds() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_completedKey);
    } catch (_) {
      // Ignore storage errors when no platform plugin channel is active.
    }
  }
}
