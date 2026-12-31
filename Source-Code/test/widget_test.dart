import 'package:flutter_test/flutter_test.dart';

import 'package:askora/app.dart';

void main() {
  testWidgets('Askora app shell renders navigation', (tester) async {
    await tester.pumpWidget(const AskoraApp());
    expect(find.text('Askora'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
  });
}
