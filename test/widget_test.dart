import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_flutter_app/main.dart';

void main() {
  testWidgets('StudyPlannerApp displays initial tasks and adds a new task',
      (WidgetTester tester) async {
    await tester.pumpWidget(const StudyPlannerApp());

    expect(find.text('AU Study Planner'), findsOneWidget);
    expect(find.text('Complete Lab 15 Git & GitHub Pages'), findsOneWidget);

    await tester.tap(find.text('New Task'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'Submit Lab 15 Links');
    await tester.enterText(find.byType(TextField).last, 'MAD');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    expect(find.text('Submit Lab 15 Links'), findsOneWidget);
  });
}
