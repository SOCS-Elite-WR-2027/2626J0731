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
}
