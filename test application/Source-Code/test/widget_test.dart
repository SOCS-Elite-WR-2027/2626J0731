import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:legal_awareness/app.dart';
import 'package:legal_awareness/models/learning_log_entry.dart';
import 'package:legal_awareness/models/user_progress.dart';
import 'package:legal_awareness/services/local_storage_service.dart';
import 'package:legal_awareness/state/app_state.dart';

class _InMemoryStorage extends LocalStorageService {
  UserProgress storedProgress = const UserProgress();
  List<LearningLogEntry> storedLogs = <LearningLogEntry>[];

  @override
  Future<UserProgress> loadProgress() async => storedProgress;

  @override
  Future<void> saveProgress(UserProgress progress) async {
    storedProgress = progress;
  }

  @override
  Future<List<LearningLogEntry>> loadLogs() async =>
      List<LearningLogEntry>.from(storedLogs);

  @override
  Future<void> saveLogs(List<LearningLogEntry> logs) async {
    storedLogs = List<LearningLogEntry>.from(logs);
  }
}

Future<AppState> _buildLoadedState() async {
  final AppState appState = AppState(storage: _InMemoryStorage());
  await appState.load();
  return appState;
}

Finder _navTab(String label) =>
    find.descendant(of: find.byType(NavigationBar), matching: find.text(label));

void main() {
  testWidgets('MainShell renders 4 tabs and switches cleanly',
      (WidgetTester tester) async {
    final AppState appState = await _buildLoadedState();
    await tester.pumpWidget(LegalAwarenessApp(appState: appState));

    expect(_navTab('Home'), findsOneWidget);
    expect(_navTab('Topics'), findsOneWidget);
    expect(_navTab('Checklist'), findsOneWidget);
    expect(_navTab('Progress'), findsOneWidget);
    expect(find.text('In an active emergency?'), findsOneWidget);
    expect(find.text('Learning Progress'), findsOneWidget);

    await tester.tap(_navTab('Topics'));
    await tester.pumpAndSettle();
    expect(find.text('10 topics'), findsOneWidget);

    await tester.tap(_navTab('Checklist'));
    await tester.pumpAndSettle();
    expect(find.text('Response Progress'), findsOneWidget);

    await tester.tap(_navTab('Progress'));
    await tester.pumpAndSettle();
    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Appearance'), findsOneWidget);
  });

  testWidgets('TopicsScreen filters and TopicDetail toggles learned/bookmark',
      (WidgetTester tester) async {
    final AppState appState = await _buildLoadedState();
    await tester.pumpWidget(LegalAwarenessApp(appState: appState));

    await tester.tap(_navTab('Topics'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Hit-and-Run');
    await tester.pumpAndSettle();
    expect(find.text('1 topic'), findsOneWidget);
    expect(find.text('Hit-and-Run Procedures'), findsOneWidget);

    await tester.tap(find.text('Hit-and-Run Procedures'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mark as Learned'));
    await tester.pumpAndSettle();
    expect(appState.isTopicCompleted('hit-and-run-procedures'), isTrue);

    await tester.tap(find.byTooltip('Bookmark topic'));
    await tester.pumpAndSettle();
    expect(appState.isTopicBookmarked('hit-and-run-procedures'), isTrue);
  });

  testWidgets('ChecklistScreen checks item, saves session, and resets',
      (WidgetTester tester) async {
    final AppState appState = await _buildLoadedState();
    await tester.pumpWidget(LegalAwarenessApp(appState: appState));

    await tester.tap(_navTab('Checklist'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Stop safely & switch on hazard lights'));
    await tester.pumpAndSettle();
    expect(appState.checkedChecklistCount, 1);

    await tester.tap(find.text('Save Session'));
    await tester.pumpAndSettle();
    expect(appState.progress.completedSessionsCount, 1);

    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Reset'));
    await tester.pumpAndSettle();
    expect(appState.checkedChecklistCount, 0);
  });

  testWidgets('ProgressScreen switches theme and creates a learning note',
      (WidgetTester tester) async {
    final AppState appState = await _buildLoadedState();
    await tester.pumpWidget(LegalAwarenessApp(appState: appState));

    await tester.tap(_navTab('Progress'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(appState.themeMode, ThemeMode.dark);

    final Finder newNoteButton = find.text('New Note');
    await tester.scrollUntilVisible(newNoteButton, 200);
    await tester.ensureVisible(newNoteButton);
    await tester.pumpAndSettle();
    await tester.tap(newNoteButton);
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Title'),
      'Insurance card check',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Notes'),
      'Keep emergency claim number accessible in glove box.',
    );
    final Finder saveButton = find.widgetWithText(FilledButton, 'Save');
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    expect(appState.logs.length, 1);
    expect(find.text('Insurance card check'), findsOneWidget);
  });
}
