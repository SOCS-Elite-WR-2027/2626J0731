import 'package:flutter/material.dart';

/// Persisted offline learning and checklist progress state.
class UserProgress {
  const UserProgress({
    this.completedTopicIds = const <String>{},
    this.bookmarkedTopicIds = const <String>{},
    this.checkedChecklistIds = const <String>{},
    this.completedSessionsCount = 0,
    this.lastSessionAt,
    this.themeMode = ThemeMode.system,
  });

  final Set<String> completedTopicIds;
  final Set<String> bookmarkedTopicIds;
  final Set<String> checkedChecklistIds;
  final int completedSessionsCount;
  final DateTime? lastSessionAt;
  final ThemeMode themeMode;

  UserProgress copyWith({
    Set<String>? completedTopicIds,
    Set<String>? bookmarkedTopicIds,
    Set<String>? checkedChecklistIds,
    int? completedSessionsCount,
    DateTime? lastSessionAt,
    ThemeMode? themeMode,
  }) {
    return UserProgress(
      completedTopicIds: completedTopicIds ?? this.completedTopicIds,
      bookmarkedTopicIds: bookmarkedTopicIds ?? this.bookmarkedTopicIds,
      checkedChecklistIds: checkedChecklistIds ?? this.checkedChecklistIds,
      completedSessionsCount:
          completedSessionsCount ?? this.completedSessionsCount,
      lastSessionAt: lastSessionAt ?? this.lastSessionAt,
      themeMode: themeMode ?? this.themeMode,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'completedTopicIds': completedTopicIds.toList(),
      'bookmarkedTopicIds': bookmarkedTopicIds.toList(),
      'checkedChecklistIds': checkedChecklistIds.toList(),
      'completedSessionsCount': completedSessionsCount,
      'lastSessionAt': lastSessionAt?.toIso8601String(),
      'themeMode': themeMode.name,
    };
  }

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    final String rawTheme = json['themeMode'] as String? ?? 'system';
    final ThemeMode parsedTheme = switch (rawTheme) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };

    return UserProgress(
      completedTopicIds: _readStringSet(json['completedTopicIds']),
      bookmarkedTopicIds: _readStringSet(json['bookmarkedTopicIds']),
      checkedChecklistIds: _readStringSet(json['checkedChecklistIds']),
      completedSessionsCount: json['completedSessionsCount'] as int? ?? 0,
      lastSessionAt: json['lastSessionAt'] is String
          ? DateTime.tryParse(json['lastSessionAt'] as String)
          : null,
      themeMode: parsedTheme,
    );
  }

  static Set<String> _readStringSet(Object? value) {
    if (value is List) {
      return value.whereType<String>().toSet();
    }
    return const <String>{};
  }
}
