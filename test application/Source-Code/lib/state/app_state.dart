import 'package:flutter/material.dart';

import '../data/seed_checklist.dart';
import '../data/seed_topics.dart';
import '../models/checklist_item.dart';
import '../models/learning_log_entry.dart';
import '../models/legal_topic.dart';
import '../models/user_progress.dart';
import '../services/local_storage_service.dart';

/// Root application state notified via [ChangeNotifier].
class AppState extends ChangeNotifier {
  AppState({LocalStorageService? storage})
      : _storage = storage ?? LocalStorageService();

  final LocalStorageService _storage;

  UserProgress _progress = const UserProgress();
  List<LearningLogEntry> _logs = <LearningLogEntry>[];
  bool _initialized = false;

  bool get initialized => _initialized;
  UserProgress get progress => _progress;
  List<LearningLogEntry> get logs => List<LearningLogEntry>.unmodifiable(_logs);
  List<LegalTopic> get topics => seedLegalTopics;
  List<ChecklistItem> get checklistItems => seedChecklistItems;
  ThemeMode get themeMode => _progress.themeMode;

  int get learnedTopicsCount => _progress.completedTopicIds.length;
  int get bookmarkedTopicsCount => _progress.bookmarkedTopicIds.length;
  int get checkedChecklistCount => _progress.checkedChecklistIds.length;

  List<String> get categories {
    final Set<String> seen = <String>{};
    for (final LegalTopic topic in seedLegalTopics) {
      seen.add(topic.category);
    }
    return seen.toList();
  }

  List<String> get checklistPhases {
    final Set<String> seen = <String>{};
    for (final ChecklistItem item in seedChecklistItems) {
      seen.add(item.phase);
    }
    return seen.toList();
  }

  List<ChecklistItem> itemsForPhase(String phase) {
    return seedChecklistItems
        .where((ChecklistItem item) => item.phase == phase)
        .toList();
  }

  LegalTopic? topicById(String? id) {
    if (id == null) {
      return null;
    }
    for (final LegalTopic topic in seedLegalTopics) {
      if (topic.id == id) {
        return topic;
      }
    }
    return null;
  }

  List<LegalTopic> get bookmarkedTopics {
    return seedLegalTopics
        .where((LegalTopic t) => _progress.bookmarkedTopicIds.contains(t.id))
        .toList();
  }

  bool isTopicCompleted(String topicId) =>
      _progress.completedTopicIds.contains(topicId);

  bool isTopicBookmarked(String topicId) =>
      _progress.bookmarkedTopicIds.contains(topicId);

  bool isChecklistItemChecked(String itemId) =>
      _progress.checkedChecklistIds.contains(itemId);

  Future<void> load() async {
    _progress = await _storage.loadProgress();
    _logs = await _storage.loadLogs();
    _initialized = true;
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _progress = _progress.copyWith(themeMode: mode);
    notifyListeners();
    await _storage.saveProgress(_progress);
  }

  Future<void> toggleTopicCompleted(String topicId) async {
    final Set<String> updated = Set<String>.from(_progress.completedTopicIds);
    if (!updated.remove(topicId)) {
      updated.add(topicId);
    }
    _progress = _progress.copyWith(completedTopicIds: updated);
    notifyListeners();
    await _storage.saveProgress(_progress);
  }

  Future<void> toggleTopicBookmarked(String topicId) async {
    final Set<String> updated = Set<String>.from(_progress.bookmarkedTopicIds);
    if (!updated.remove(topicId)) {
      updated.add(topicId);
    }
    _progress = _progress.copyWith(bookmarkedTopicIds: updated);
    notifyListeners();
    await _storage.saveProgress(_progress);
  }

  Future<void> toggleChecklistItem(String itemId) async {
    final Set<String> updated = Set<String>.from(_progress.checkedChecklistIds);
    if (!updated.remove(itemId)) {
      updated.add(itemId);
    }
    _progress = _progress.copyWith(checkedChecklistIds: updated);
    notifyListeners();
    await _storage.saveProgress(_progress);
  }

  Future<void> resetChecklist() async {
    _progress = _progress.copyWith(checkedChecklistIds: const <String>{});
    notifyListeners();
    await _storage.saveProgress(_progress);
  }

  Future<void> saveChecklistSession() async {
    _progress = _progress.copyWith(
      completedSessionsCount: _progress.completedSessionsCount + 1,
      lastSessionAt: DateTime.now(),
    );
    notifyListeners();
    await _storage.saveProgress(_progress);
  }

  Future<void> addLogEntry({
    String? topicId,
    required String title,
    required String notes,
    required String category,
  }) async {
    final DateTime now = DateTime.now();
    final LearningLogEntry entry = LearningLogEntry(
      id: now.microsecondsSinceEpoch.toString(),
      topicId: topicId,
      title: title.trim(),
      notes: notes.trim(),
      category: category.trim().isEmpty ? 'General' : category.trim(),
      createdAt: now,
      updatedAt: now,
    );
    _logs = <LearningLogEntry>[entry, ..._logs];
    notifyListeners();
    await _storage.saveLogs(_logs);
  }

  Future<void> updateLogEntry(LearningLogEntry updated) async {
    final DateTime now = DateTime.now();
    final LearningLogEntry stamped = updated.copyWith(
      title: updated.title.trim(),
      notes: updated.notes.trim(),
      category: updated.category.trim().isEmpty
          ? 'General'
          : updated.category.trim(),
      updatedAt: now,
    );
    _logs = _logs
        .map((LearningLogEntry item) => item.id == stamped.id ? stamped : item)
        .toList();
    notifyListeners();
    await _storage.saveLogs(_logs);
  }

  Future<void> deleteLogEntry(String id) async {
    _logs = _logs.where((LearningLogEntry item) => item.id != id).toList();
    notifyListeners();
    await _storage.saveLogs(_logs);
  }
}
