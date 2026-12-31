import 'package:flutter_test/flutter_test.dart';

import 'package:askora/app.dart';
import 'package:askora/widgets/askora_logo.dart';

void main() {
  testWidgets('Askora splash screen animates and transitions to app shell',
      (tester) async {
    await tester.pumpWidget(const AskoraApp());

    expect(find.byType(AskoraLogo), findsOneWidget);
    expect(find.text('Askora'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2200));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
  });

  testWidgets('Askora app shell renders navigation directly', (tester) async {
    await tester.pumpWidget(const AskoraApp(showSplash: false));
    expect(find.text('Askora'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
  });
}
