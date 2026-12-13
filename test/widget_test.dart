// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:quran_mvp/main.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('app shows splash art then opens the Quran home', (tester) async {
    await tester.pumpWidget(const QuranApp());

    expect(find.byType(Image), findsOneWidget);
    expect(find.text('قرآن طبق تنزیل'), findsNothing);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('قرآن طبق تنزیل'), findsOneWidget);
    expect(find.text('سوره‌ها'), findsOneWidget);
    expect(find.text('آیه‌ها و معانی'), findsOneWidget);
    expect(find.text('نام سوره را جستجو کنید...'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    expect(find.byIcon(Icons.search), findsOneWidget);
    expect(find.byTooltip('جستجو در قرآن'), findsNothing);
  });
}
