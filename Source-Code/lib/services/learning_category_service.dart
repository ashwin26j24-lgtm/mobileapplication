import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../theme/theme.dart';

/// Provides offline English learning categories with search and level filtering.
class LearningCategoryService {
  const LearningCategoryService();

  static const List<String> levels = [
    'All',
    'Beginner',
    'Intermediate',
    'All Levels',
  ];

  static const List<LearningCategory> categories = [
    LearningCategory(
      id: 'grammar',
      number: 1,
      title: 'Grammar Essentials',
      subtitle: 'Master sentence structure, tenses, and everyday grammar rules.',
      levelLabel: 'Beginner',
      lessonCount: 8,
      icon: Icons.rule_rounded,
      accentColor: AppColors.indigo,
      keyTopics: ['Parts of Speech', 'Present & Past Tenses', 'Articles', 'Subject-Verb Agreement'],
    ),
    LearningCategory(
      id: 'vocabulary',
      number: 2,
      title: 'Vocabulary Builder',
      subtitle: 'Expand high-frequency words, synonyms, and natural collocations.',
      levelLabel: 'All Levels',
      lessonCount: 7,
      icon: Icons.auto_stories_outlined,
      accentColor: AppColors.teal,
      keyTopics: ['Daily Words', 'Synonyms & Antonyms', 'Word Roots', 'Collocations'],
    ),
    LearningCategory(
      id: 'speaking',
      number: 3,
      title: 'Speaking & Pronunciation',
      subtitle: 'Improve clarity, word stress, intonation, and speaking flow.',
      levelLabel: 'All Levels',
      lessonCount: 6,
      icon: Icons.record_voice_over_outlined,
      accentColor: AppColors.amber,
      keyTopics: ['Vowel Sounds', 'Word Stress', 'Intonation', 'Shadowing Practice'],
    ),
    LearningCategory(
      id: 'listening',
      number: 4,
      title: 'Listening Comprehension',
      subtitle: 'Train your ear to catch main ideas, tone, and key details.',
      levelLabel: 'Beginner',
      lessonCount: 5,
      icon: Icons.headphones_outlined,
      accentColor: AppColors.indigo,
      keyTopics: ['Active Listening', 'Main Ideas', 'Note-Taking', 'Speaker Intent'],
    ),
    LearningCategory(
      id: 'reading',
      number: 5,
      title: 'Reading Skills',
      subtitle: 'Build speed and understanding across articles, stories, and reports.',
      levelLabel: 'Intermediate',
      lessonCount: 6,
      icon: Icons.chrome_reader_mode_outlined,
      accentColor: AppColors.teal,
      keyTopics: ['Skimming', 'Scanning', 'Context Clues', 'Summarizing'],
    ),
    LearningCategory(
      id: 'writing',
      number: 6,
      title: 'Writing & Emails',
      subtitle: 'Write clear paragraphs, messages, and polished professional emails.',
      levelLabel: 'Intermediate',
      lessonCount: 6,
      icon: Icons.edit_outlined,
      accentColor: AppColors.amber,
      keyTopics: ['Paragraph Clarity', 'Formal Emails', 'Punctuation', 'Self-Editing'],
    ),
    LearningCategory(
      id: 'idioms',
      number: 7,
      title: 'Idioms & Phrasal Verbs',
      subtitle: 'Sound more natural with commonly used phrases and expressions.',
      levelLabel: 'Intermediate',
      lessonCount: 5,
      icon: Icons.chat_bubble_outline_rounded,
      accentColor: AppColors.indigo,
      keyTopics: ['Everyday Idioms', 'Phrasal Verbs', 'Polite Expressions', 'Common Mistakes'],
    ),
    LearningCategory(
      id: 'workplace',
      number: 8,
      title: 'Workplace & Interviews',
      subtitle: 'Prepare for meetings, introductions, presentations, and interviews.',
      levelLabel: 'All Levels',
      lessonCount: 6,
      icon: Icons.work_outline_rounded,
      accentColor: AppColors.teal,
      keyTopics: ['Self-Introduction', 'Interview Answers', 'Meeting Etiquette', 'Presentations'],
    ),
  ];

  List<LearningCategory> getAll() => categories;

  LearningCategory? getById(String id) {
    for (final category in categories) {
      if (category.id == id) return category;
    }
    return null;
  }

  List<LearningCategory> filter({
    String query = '',
    String level = 'All',
  }) {
    final normalized = query.trim().toLowerCase();
    return categories.where((category) {
      final matchesLevel = level == 'All' || category.levelLabel == level;
      if (!matchesLevel) return false;
      if (normalized.isEmpty) return true;
      return category.title.toLowerCase().contains(normalized) ||
          category.subtitle.toLowerCase().contains(normalized) ||
          category.keyTopics.any((t) => t.toLowerCase().contains(normalized));
    }).toList();
  }
}
