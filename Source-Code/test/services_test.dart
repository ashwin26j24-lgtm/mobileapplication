import 'package:flutter_test/flutter_test.dart';

import 'package:askora/database/database.dart';
import 'package:askora/models/models.dart';
import 'package:askora/services/services.dart';

void main() {
  test('PasswordHasher produces salted verifiable hashes', () {
    final salt = PasswordHasher.generateSalt();
    final hash = PasswordHasher.hashPassword('secret123', salt);
    expect(PasswordHasher.verify('secret123', salt, hash), isTrue);
    expect(PasswordHasher.verify('wrongpass', salt, hash), isFalse);
  });

  test('QuestionsDatabase filtering and search work accurately', () {
    expect(QuestionsDatabase.count, greaterThanOrEqualTo(100));
    expect(QuestionsDatabase.byTopic('grammar').length, 25);
    expect(QuestionsDatabase.byTopic('prepositions').length, 25);
    expect(QuestionsDatabase.byTopic('questions').length, 25);
    expect(QuestionsDatabase.byTopic('telephone').length, 30);
    expect(QuestionsDatabase.byDifficulty(DifficultyLevel.beginner), isNotEmpty);
    expect(QuestionsDatabase.search('workshop'), isNotEmpty);
  });

  test('ChecklistService default items are unique with lessons and activities', () {
    final ids = <String>{};
    var lessons = 0;
    var activities = 0;
    for (final item in ChecklistService.defaultItems) {
      expect(ids.add(item.id), isTrue);
      if (item.kind == ChecklistKind.lesson) lessons++;
      if (item.kind == ChecklistKind.activity) activities++;
    }
    expect(lessons, 8);
    expect(activities, 6);
  });

  test('LearningActivityService answer normalization handles punctuation and case', () {
    expect(LearningActivityService.matchesAnswer('  Return. ', 'return'), isTrue);
    expect(
      LearningActivityService.matchesAnswer(
        'He does not like public speaking.',
        'he does not like public speaking',
      ),
      isTrue,
    );
    expect(LearningActivityService.matchesAnswer('wrong', 'goes'), isFalse);
  });

  test('LocalizationService falls back cleanly and translates Tamil categories', () {
    expect(LocalizationService.tr(AppLanguage.tamil, 'tab_profile'), 'சுயவிவரம்');
    expect(LocalizationService.tr(AppLanguage.english, 'unknown_key'), 'unknown_key');
    for (final category in LearningCategoryService.categories) {
      expect(LocalizationService.categoryTamilFor(category.id), isNotNull);
    }
  });
}
