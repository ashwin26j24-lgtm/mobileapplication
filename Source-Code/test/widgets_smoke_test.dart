import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:askora/models/models.dart';
import 'package:askora/screens/screens.dart';

void main() {
  testWidgets('TelephoneConversationsScreen renders call scenarios',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: TelephoneConversationsScreen()),
    );
    expect(find.text('Booking an Appointment'), findsOneWidget);
    expect(find.text('Asking for Information'), findsOneWidget);
  });

  testWidgets('QuestionFormationScreen switches between Guide and Exercises',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: QuestionFormationScreen()),
    );
    expect(find.text('Yes / No Questions'), findsOneWidget);
    await tester.tap(find.text('Exercises'));
    await tester.pumpAndSettle();
    expect(find.text('EXERCISE 1 OF 6'), findsOneWidget);
  });

  testWidgets('PrepositionPracticeScreen switches to fill-in practice',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: PrepositionPracticeScreen()),
    );
    expect(find.text('Prepositions of Time'), findsOneWidget);
    await tester.tap(find.text('Practice'));
    await tester.pumpAndSettle();
    expect(find.text('QUESTION 1 OF 8'), findsOneWidget);
  });

  testWidgets('LearningActivitiesScreen lists all four activity modes',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: LearningActivitiesScreen()),
    );
    expect(find.text('Fill in the Blanks'), findsOneWidget);
    expect(find.text('Multiple Choice'), findsOneWidget);
    expect(find.text('Matching Pairs'), findsOneWidget);
    expect(find.text('Sentence Correction'), findsOneWidget);
  });

  testWidgets('PracticeSetupScreen displays topic, difficulty, and summary',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: PracticeSetupScreen()),
    );
    expect(find.text('Choose Topic'), findsOneWidget);
    expect(find.text('Difficulty Level'), findsOneWidget);
    expect(find.text('SESSION SUMMARY'), findsOneWidget);
  });

  testWidgets('AchievementsScreen renders unlock progress and badges',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: AchievementsScreen(
          completedLessons: 1,
          records: [
            PracticeRecord(
              id: 'a1',
              topicLabel: 'Grammar',
              difficultyLabel: 'Beginner',
              correctAnswers: 5,
              totalQuestions: 5,
              completedAtIso: DateTime.now().toIso8601String(),
            ),
          ],
        ),
      ),
    );
    expect(find.text('First Step'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Perfect Round'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Perfect Round'), findsOneWidget);
  });
}
