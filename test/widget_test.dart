import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bizzcard/main.dart';

void main() {
  testWidgets('AppBar has the required title and color', (tester) async {
    await tester.pumpWidget(const BizzCardApp());

    final appBar = tester.widget<AppBar>(find.byType(AppBar));
    expect(appBar.backgroundColor, Colors.blueAccent);
    expect(
      find.descendant(of: find.byType(AppBar), matching: find.text('BizzCard')),
      findsOneWidget,
    );
  });

  testWidgets('Profile picture is circular', (tester) async {
    await tester.pumpWidget(const BizzCardApp());

    expect(find.byType(CircleAvatar), findsOneWidget);
  });

  testWidgets('Name is bold at size 30', (tester) async {
    await tester.pumpWidget(const BizzCardApp());

    final name = tester.widget<Text>(find.text('$firstName $lastName'));
    expect(name.style?.fontSize, 30);
    expect(name.style?.fontWeight, FontWeight.bold);
  });

  testWidgets('Age, email and phone are at size 20', (tester) async {
    await tester.pumpWidget(const BizzCardApp());

    for (final value in ['Age: $age', email, phone]) {
      final text = tester.widget<Text>(find.text(value));
      expect(text.style?.fontSize, 20);
    }
  });

  testWidgets('Card does not overflow on a small phone', (tester) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const BizzCardApp());

    expect(tester.takeException(), isNull);
  });
}
