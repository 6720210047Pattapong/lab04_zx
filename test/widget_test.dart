// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lab04_047/main.dart';

void main() {
  testWidgets('shows international and electrical registered activities',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('อินเตอร์'), findsOneWidget);
    expect(find.text('ไฟฟ้า'), findsOneWidget);
    expect(find.byIcon(Icons.language), findsOneWidget);
    expect(find.byIcon(Icons.electrical_services), findsOneWidget);

    await tester.tap(find.text('อินเตอร์'));
    await tester.pumpAndSettle();

    expect(find.text('ชื่อกิจกรรม: อินเตอร์'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image == const AssetImage('img/international.jpeg'),
      ),
      findsOneWidget,
    );
  });
}
