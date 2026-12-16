import 'package:flutter_test/flutter_test.dart';

import 'package:campus_app/main.dart';

void main() {
  testWidgets('Campus sign-up screen renders', (WidgetTester tester) async {
    await tester.pumpWidget(const CampusApp());
    await tester.pumpAndSettle();

    expect(find.text('Campus Sign Up'), findsOneWidget);
    expect(find.text('Create Account'), findsOneWidget);
  });
}