import 'package:flutter_test/flutter_test.dart';
import 'package:legal_awareness/app.dart';
import 'package:legal_awareness/state/app_state.dart';

void main() {
  testWidgets('MainShell renders 4 bottom navigation tabs',
      (WidgetTester tester) async {
    final AppState appState = AppState();
    await tester.pumpWidget(LegalAwarenessApp(appState: appState));

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Topics'), findsOneWidget);
    expect(find.text('Checklist'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);

    await tester.tap(find.text('Topics'));
    await tester.pumpAndSettle();
    expect(find.text('Topics library — coming in M4.'), findsOneWidget);

    await tester.tap(find.text('Checklist'));
    await tester.pumpAndSettle();
    expect(
      find.text('Accident response checklist — coming in M5.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    expect(find.text('Progress & learning log — coming in M6.'), findsOneWidget);
  });
}
