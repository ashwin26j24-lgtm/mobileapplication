import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:askora/app.dart';
import 'package:askora/database/questions_database.dart';
import 'package:askora/models/app_language.dart';
import 'package:askora/models/practice_record.dart';
import 'package:askora/models/practice_session.dart';
import 'package:askora/screens/learning_checklist_screen.dart';
import 'package:askora/screens/practice_session_screen.dart';
import 'package:askora/screens/progress_screen.dart';
import 'package:askora/screens/saved_screen.dart';
import 'package:askora/services/achievement_service.dart';
import 'package:askora/services/localization_service.dart';
import 'package:askora/services/progress_service.dart';
import 'package:askora/services/checklist_service.dart';
import 'package:askora/services/communication_lesson_service.dart';
import 'package:askora/services/learning_activity_service.dart';
import 'package:askora/services/learning_category_service.dart';
import 'package:askora/services/phone_scenario_service.dart';
import 'package:askora/services/practice_bank_service.dart';
import 'package:askora/services/preposition_service.dart';
import 'package:askora/services/question_formation_service.dart';
import 'package:askora/widgets/askora_logo.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('QuestionsDatabase stores 100+ unique valid questions with explanations', () {
    expect(QuestionsDatabase.count, greaterThanOrEqualTo(100));
    final ids = <String>{};
    for (final q in QuestionsDatabase.all) {
      expect(ids.add(q.id), isTrue, reason: 'Duplicate id: ${q.id}');
      expect(q.options.length, greaterThanOrEqualTo(2));
      expect(q.correctIndex, inInclusiveRange(0, q.options.length - 1));
      expect(q.explanation.trim(), isNotEmpty);
    }
  });
  test('PracticeBankService builds filtered sessions by topic and difficulty', () {
    const bank = PracticeBankService();
    final session = bank.buildSession(
      const PracticeConfig(
        topicId: 'questions',
        difficulty: DifficultyLevel.intermediate,
        questionCount: 4,
      ),
    );
    expect(session.length, 4);
    expect(session.first.topicId, 'questions');
    expect(session.first.difficulty, DifficultyLevel.intermediate);
  });
  test('LearningActivityService provides all four activity banks and matcher', () {
    expect(LearningActivityService.fillBlanks.length, 4);
    expect(LearningActivityService.multipleChoice.length, 4);
    expect(LearningActivityService.matchPairs.length, 4);
    expect(LearningActivityService.sentenceCorrections.length, 4);
    expect(LearningActivityService.matchesAnswer(' Goes! ', 'goes'), isTrue);
  });
  test('PrepositionService exposes rule groups and exercises', () {
    const service = PrepositionService();
    expect(service.getGroups().length, 4);
    expect(service.getExercises().length, 8);
  });
  test('QuestionFormationService provides patterns and exercises', () {
    const service = QuestionFormationService();
    expect(service.getPatterns().length, 4);
    expect(service.getExercises().length, 6);
  });
  test('LearningCategoryService organizes English materials into 8 categories', () {
    const service = LearningCategoryService();
    expect(service.getAll().length, 8);
    expect(service.filter(query: 'emails').single.id, 'writing');
    expect(service.filter(level: 'Beginner').length, 2);
  });

  test('PhoneScenarioService includes examples and practice steps', () {
    const service = PhoneScenarioService();
    final scenarios = service.getAll();
    expect(scenarios.length, 4);
    for (final scenario in scenarios) {
      expect(scenario.exampleDialogue, isNotEmpty);
      expect(scenario.practiceSteps, isNotEmpty);
    }
  });

  test('CommunicationLessonService covers every category with examples and phrases', () {
    const categoryService = LearningCategoryService();
    const lessonService = CommunicationLessonService();
    for (final category in categoryService.getAll()) {
      final lesson = lessonService.getByCategory(category.id);
      expect(lesson, isNotNull);
      expect(lesson!.explanation, isNotEmpty);
      expect(lesson.examples, isNotEmpty);
      expect(lesson.usefulPhrases, isNotEmpty);
    }
  });
  testWidgets('Askora splash screen transitions to onboarding', (tester) async {
    await tester.pumpWidget(const AskoraApp(showOnboarding: true, showAuth: true));

    expect(find.byType(AskoraLogo), findsOneWidget);
    expect(find.text('Askora'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2200));
    await tester.pumpAndSettle();

    expect(find.text('Structured Learning Materials'), findsOneWidget);
  });

  testWidgets('Onboarding steps through three screens into auth screen',
      (tester) async {
    await tester.pumpWidget(
      const AskoraApp(showSplash: false, showOnboarding: true, showAuth: true),
    );

    expect(find.text('Structured Learning Materials'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.text('Build Real Communication Skills'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.text('Track Your Progress Locally'), findsOneWidget);
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Continue as Guest'), findsOneWidget);
  });

  testWidgets('Guest access enters five-tab Askora shell', (tester) async {
    await tester.pumpWidget(
      const AskoraApp(showSplash: false, showOnboarding: false, showAuth: true),
    );

    final guestButton = find.text('Continue as Guest');
    await tester.scrollUntilVisible(
      guestButton,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(guestButton);
    await tester.pumpAndSettle();

    expect(find.text('Welcome, Guest User'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);
    expect(find.text('Practice'), findsWidgets);
    expect(find.text('Progress'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets(
      'Home dashboard displays welcome, daily activities, progress, and recent topics',
      (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const AskoraApp(showSplash: false, showOnboarding: false, showAuth: false),
    );

    expect(find.text('Learning Progress'), findsOneWidget);
    expect(find.text('Daily Activities'), findsOneWidget);
    expect(find.text('Quick Concept Read'), findsOneWidget);

    await tester.tap(find.text('Quick Concept Read'));
    await tester.pumpAndSettle();
    expect(find.text('1/3'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Recent Topics'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Recent Topics'), findsOneWidget);
    expect(find.text('No recent topics yet'), findsOneWidget);
  });

  testWidgets(
      'PracticeSessionScreen shows one question with immediate feedback',
      (tester) async {
    final questions = QuestionsDatabase.all.take(2).toList();
    await tester.pumpWidget(
      MaterialApp(
        home: PracticeSessionScreen(
          config: const PracticeConfig(
            topicId: 'grammar',
            difficulty: DifficultyLevel.beginner,
            questionCount: 2,
          ),
          topicLabel: 'Grammar & Style',
          questions: questions,
        ),
      ),
    );

    expect(find.text('Question 1 of 2'), findsOneWidget);
    expect(find.text(questions.first.prompt), findsOneWidget);

    final correctText = questions.first.options[questions.first.correctIndex];
    await tester.tap(find.text(correctText));
    await tester.pumpAndSettle();

    expect(find.text('Correct Answer!'), findsOneWidget);
    expect(find.text('Score: 1'), findsOneWidget);

    await tester.ensureVisible(find.text('Next Question'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next Question'));
    await tester.pumpAndSettle();
    expect(find.text('Question 2 of 2'), findsOneWidget);
  });

  testWidgets('LearningChecklistScreen toggles lessons and updates progress',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: LearningChecklistScreen()),
    );

    expect(find.text('Checklist Progress'), findsOneWidget);
    expect(find.text('0%'), findsOneWidget);

    await tester.tap(find.text(ChecklistService.defaultItems.first.title));
    await tester.pumpAndSettle();

    expect(find.text('1 of 14 items completed (saved offline)'), findsOneWidget);
  });

  testWidgets('SavedScreen displays bookmarked learning topics', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SavedScreen(initialBookmarkedIds: {'grammar', 'writing'}),
      ),
    );

    expect(find.text('Grammar Essentials'), findsOneWidget);
    expect(find.text('Writing & Emails'), findsOneWidget);
    expect(find.text('Listening Comprehension'), findsNothing);
  });

  test('ProgressService computes accuracy and 7-day weekly stats', () {
    final now = DateTime(2026, 12, 31, 12, 0);
    final records = [
      PracticeRecord(
        id: 'r1',
        topicLabel: 'Questions',
        difficultyLabel: 'Beginner',
        correctAnswers: 4,
        totalQuestions: 5,
        completedAtIso: now.toIso8601String(),
      ),
      PracticeRecord(
        id: 'r2',
        topicLabel: 'Prepositions',
        difficultyLabel: 'Intermediate',
        correctAnswers: 3,
        totalQuestions: 5,
        completedAtIso: now.subtract(const Duration(days: 2)).toIso8601String(),
      ),
    ];
    expect(ProgressService.computeOverallAccuracy(records), 70);
    final stats = ProgressService.buildWeeklyStats(records, now: now);
    expect(stats.length, 7);
    expect(stats.last.count, 1);
  });

  testWidgets('ProgressScreen displays metrics, weekly chart, and scores',
      (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: ProgressScreen(
          initialCompletedChecklistIds: const {'chk-lesson-grammar'},
          initialRecords: [
            PracticeRecord(
              id: 'r1',
              topicLabel: 'Grammar & Style',
              difficultyLabel: 'Beginner',
              correctAnswers: 4,
              totalQuestions: 5,
              completedAtIso: DateTime.now().toIso8601String(),
            ),
          ],
        ),
      ),
    );

    expect(find.text('1/8'), findsOneWidget);
    expect(find.text('80%'), findsWidgets);
    expect(find.text('Weekly Progress'), findsOneWidget);
    expect(find.text('Grammar & Style'), findsOneWidget);
  });

  test('AchievementService unlocks lesson, score, and streak badges', () {
    final now = DateTime(2026, 12, 31, 12, 0);
    final records = List.generate(3, (i) {
      return PracticeRecord(
        id: 'r$i',
        topicLabel: 'Grammar',
        difficultyLabel: 'Beginner',
        correctAnswers: i == 0 ? 5 : 4,
        totalQuestions: 5,
        completedAtIso: now.subtract(Duration(days: i)).toIso8601String(),
      );
    });
    expect(AchievementService.computeStreakDays(records, now: now), 3);
    final badges = AchievementService.evaluate(
      completedLessons: 4,
      records: records,
      now: now,
    );
    expect(badges.where((b) => b.isUnlocked).length, 6);
  });

  test('LocalizationService provides English and Tamil strings and notes', () {
    expect(LocalizationService.tr(AppLanguage.english, 'tab_learn'), 'Learn');
    expect(LocalizationService.tr(AppLanguage.tamil, 'tab_learn'), 'கற்றல்');
    expect(LocalizationService.categoryTamilFor('grammar')?.titleTa, isNotEmpty);
  });

  testWidgets('Five navigation tabs switch screens', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const AskoraApp(showSplash: false, showOnboarding: false, showAuth: false),
    );

    expect(find.text('Askora'), findsOneWidget);

    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();
    expect(find.text('English Learning Categories'), findsOneWidget);
    expect(find.text('Grammar Essentials'), findsOneWidget);

    await tester.tap(find.text('Practice'));
    await tester.pumpAndSettle();
    expect(find.text('Communication Practice'), findsOneWidget);
    expect(find.text('Custom Practice Setup'), findsOneWidget);
    expect(find.text('Telephone Conversations'), findsOneWidget);
    expect(find.text('Question Formation'), findsOneWidget);
    expect(find.text('Preposition Practice'), findsOneWidget);
    expect(find.text('Learning Activities'), findsOneWidget);

    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    expect(find.text('Weekly Progress'), findsOneWidget);
    expect(find.text('Learning Checklist'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Theme Settings'), findsOneWidget);
    expect(find.text('Reset Learning Progress'), findsOneWidget);
    expect(find.text('Offline-first design'), findsOneWidget);
  });
}
