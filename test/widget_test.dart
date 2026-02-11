import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:facturo_ai/main.dart';

void main() {
  testWidgets('Facturo AI app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FacturoApp());

    // Verify that login screen is displayed
    expect(find.text('Facturo AI'), findsWidgets);
  });
}
