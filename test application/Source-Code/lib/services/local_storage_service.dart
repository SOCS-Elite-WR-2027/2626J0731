import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/learning_log_entry.dart';
import '../models/user_progress.dart';

/// Offline JSON persistence backed by [SharedPreferences].
class LocalStorageService {
  static const String _progressKey = 'legal_awareness.user_progress.v1';
  static const String _logsKey = 'legal_awareness.learning_logs.v1';

  Future<UserProgress> loadProgress() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? raw = prefs.getString(_progressKey);
    if (raw == null || raw.isEmpty) {
      return const UserProgress();
    }
    try {
      final Object? decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return UserProgress.fromJson(decoded);
      }
    } catch (_) {
      // Corrupted JSON falls back cleanly to defaults.
    }
    return const UserProgress();
  }

  Future<void> saveProgress(UserProgress progress) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_progressKey, jsonEncode(progress.toJson()));
  }

  Future<List<LearningLogEntry>> loadLogs() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? raw = prefs.getString(_logsKey);
    if (raw == null || raw.isEmpty) {
      return <LearningLogEntry>[];
    }
    try {
      final Object? decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded
            .whereType<Map<String, dynamic>>()
            .map(LearningLogEntry.fromJson)
            .toList();
      }
    } catch (_) {
      // Corrupted JSON falls back cleanly to an empty list.
    }
    return <LearningLogEntry>[];
  }

  Future<void> saveLogs(List<LearningLogEntry> logs) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> payload =
        logs.map((LearningLogEntry e) => e.toJson()).toList();
    await prefs.setString(_logsKey, jsonEncode(payload));
  }
}
