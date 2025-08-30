// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:in_the_closet_app/app.dart';

void main() {
  testWidgets('In The Closet app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const InTheClosetApp());

    // Verify that our app shows the home screen
    expect(find.text('홈 화면'), findsOneWidget);
    
    // Verify that bottom navigation is present
    expect(find.text('홈'), findsOneWidget);
    expect(find.text('옷장'), findsOneWidget);
    expect(find.text('코디'), findsOneWidget);
    expect(find.text('탐색'), findsOneWidget);
    expect(find.text('프로필'), findsOneWidget);
  });
}
