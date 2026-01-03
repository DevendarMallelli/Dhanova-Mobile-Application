import 'package:dhanova_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App starts without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const DhanovaApp());
    // If we get here without exceptions, the test passes
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}

