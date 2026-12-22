// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Profile screen shows profile statistics and separators', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Mostafa Abosamra'), findsOneWidget);
    expect(find.text('Flutter Developer'), findsOneWidget);
    expect(find.text('24'), findsOneWidget);
    expect(find.text('Projects'), findsOneWidget);
    expect(find.text('1.2k'), findsOneWidget);
    expect(find.text('Followers'), findsOneWidget);
    expect(find.text('180'), findsOneWidget);
    expect(find.text('Following'), findsOneWidget);
    expect(find.byType(CircleAvatar), findsOneWidget);
    expect(find.byType(GridView), findsOneWidget);
    expect(find.byIcon(Icons.facebook), findsOneWidget);
    expect(find.byIcon(Icons.chat), findsOneWidget);
    expect(find.byIcon(Icons.camera_alt_outlined), findsOneWidget);
    expect(find.text('Logout'), findsOneWidget);
    expect(find.text('Account details'), findsOneWidget);

    final logoutButton = find.widgetWithText(ElevatedButton, 'Logout');
    expect(tester.widget<ElevatedButton>(logoutButton).onPressed, isNull);
    expect(
      tester.getSize(logoutButton).width,
      tester.view.physicalSize.width / tester.view.devicePixelRatio - 40,
    );
  });
}
