// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.


import 'package:flutter_test/flutter_test.dart';

import 'package:ev_point/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const EVPointApp());

    // Verify 'Good Evening, Driver' is present.
    // Note: Since we have animations, we might need to pump frames.
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();

    // Verify 'Power Your Journey' is present (Welcome Screen).
    expect(find.text('Power Your Journey'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });
}
