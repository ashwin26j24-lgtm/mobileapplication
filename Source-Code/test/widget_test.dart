import 'package:flutter_test/flutter_test.dart';

import 'package:askora/app.dart';
import 'package:askora/widgets/askora_logo.dart';

void main() {
  testWidgets('Askora splash screen transitions to onboarding', (tester) async {
    await tester.pumpWidget(const AskoraApp(showOnboarding: true));

    expect(find.byType(AskoraLogo), findsOneWidget);
    expect(find.text('Askora'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2200));
    await tester.pumpAndSettle();

    expect(find.text('Structured Learning Materials'), findsOneWidget);
  });

  testWidgets('Onboarding steps through three screens into app shell',
      (tester) async {
    await tester.pumpWidget(
      const AskoraApp(showSplash: false, showOnboarding: true),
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

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
  });

  testWidgets('Askora app shell renders navigation directly', (tester) async {
    await tester.pumpWidget(
      const AskoraApp(showSplash: false, showOnboarding: false),
    );
    expect(find.text('Askora'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
  });
}
