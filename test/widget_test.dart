import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:expense_tracker_app/main.dart';

void main() {
  testWidgets('App starts on the login screen when nobody is signed in', (
    WidgetTester tester,
  ) async {
    // Secure storage holds no token, so the user is not signed in.
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
      (call) async => null,
    );

    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('Welcome Back'), findsOneWidget);
  });
}
