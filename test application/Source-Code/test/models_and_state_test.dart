import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:legal_awareness/models/learning_log_entry.dart';
import 'package:legal_awareness/models/user_progress.dart';
import 'package:legal_awareness/services/local_storage_service.dart';
import 'package:legal_awareness/state/app_state.dart';

class _FakeStorage extends LocalStorageService {
  UserProgress progress = const UserProgress();
  List<LearningLogEntry> logs = <LearningLogEntry>[];

  @override
  Future<UserProgress> loadProgress() async => progress;

  @override
  Future<void> saveProgress(UserProgress value) async {
    progress = value;
  }

  @override
  Future<List<LearningLogEntry>> loadLogs() async =>
      List<LearningLogEntry>.from(logs);

  @override
  Future<void> saveLogs(List<LearningLogEntry> value) async {
    logs = List<LearningLogEntry>.from(value);
  }
}

void main() {
  group('UserProgress JSON', () {
    test('round-trips sets, session metadata, and themeMode', () {
      final DateTime timestamp = DateTime.utc(2026, 12, 19, 8, 30);
      final UserProgress original = UserProgress(
        completedTopicIds: const <String>{'police-reporting-basics'},
        bookmarkedTopicIds: const <String>{'hit-and-run-procedures'},
        checkedChecklistIds: const <String>{'safe-stop', 'info-photos'},
        completedSessionsCount: 3,
        lastSessionAt: timestamp,
        themeMode: ThemeMode.dark,
      );

      final UserProgress decoded = UserProgress.fromJson(original.toJson());
      expect(decoded.completedTopicIds, original.completedTopicIds);
      expect(decoded.bookmarkedTopicIds, original.bookmarkedTopicIds);
      expect(decoded.checkedChecklistIds, original.checkedChecklistIds);
      expect(decoded.completedSessionsCount, 3);
      expect(decoded.lastSessionAt, timestamp);
      expect(decoded.themeMode, ThemeMode.dark);
    });
  });

  group('LearningLogEntry JSON', () {
    test('round-trips and supports clearing topicId via copyWith', () {
      final DateTime created = DateTime.utc(2026, 12, 19, 9, 0);
      final LearningLogEntry entry = LearningLogEntry(
        id: '1',
        topicId: 'police-reporting-basics',
        title: 'Case reference note',
        notes: 'Ask for incident reference number.',
        category: 'Reporting',
        createdAt: created,
        updatedAt: created,
      );

      final LearningLogEntry decoded =
          LearningLogEntry.fromJson(entry.toJson());
      expect(decoded.topicId, 'police-reporting-basics');
      expect(decoded.title, entry.title);
      expect(decoded.category, 'Reporting');

      final LearningLogEntry unlinked = decoded.copyWith(clearTopicId: true);
      expect(unlinked.topicId, isNull);
    });
  });

  group('AppState seed data and CRUD', () {
    test('loads 10 topics and 16 checklist items across 4 phases', () async {
      final AppState state = AppState(storage: _FakeStorage());
      await state.load();

      expect(state.initialized, isTrue);
      expect(state.topics.length, 10);
      expect(state.checklistItems.length, 16);
      expect(state.checklistPhases.length, 4);
    });

    test('persists topic toggles, checklist actions, and log CRUD', () async {
      final _FakeStorage storage = _FakeStorage();
      final AppState state = AppState(storage: storage);
      await state.load();

      await state.toggleTopicCompleted('scene-safety-duty-to-stop');
      expect(state.isTopicCompleted('scene-safety-duty-to-stop'), isTrue);
      await state.toggleTopicCompleted('scene-safety-duty-to-stop');
      expect(state.isTopicCompleted('scene-safety-duty-to-stop'), isFalse);

      await state.toggleTopicBookmarked('emergency-medical-aid');
      expect(state.bookmarkedTopicsCount, 1);

      await state.toggleChecklistItem('safe-stop');
      expect(state.checkedChecklistCount, 1);
      await state.saveChecklistSession();
      expect(storage.progress.completedSessionsCount, 1);
      await state.resetChecklist();
      expect(state.checkedChecklistCount, 0);

      await state.addLogEntry(
        topicId: 'emergency-medical-aid',
        title: 'Emergency tip',
        notes: 'Save local emergency number.',
        category: 'Scene Safety',
      );
      expect(state.logs.length, 1);

      final LearningLogEntry created = state.logs.first;
      await state.updateLogEntry(
        created.copyWith(title: 'Updated tip', clearTopicId: true),
      );
      expect(state.logs.first.title, 'Updated tip');
      expect(state.logs.first.topicId, isNull);

      await state.deleteLogEntry(created.id);
      expect(state.logs, isEmpty);
    });
  });
}
