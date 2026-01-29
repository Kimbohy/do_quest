import 'package:flutter_test/flutter_test.dart';
import 'package:do_quest/main.dart';

void main() {
  testWidgets('DoQuest app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const DoQuestApp());

    // Verify that our quest log is displayed
    expect(find.text('⚔️ QUEST LOG ⚔️'), findsOneWidget);
  });
}
