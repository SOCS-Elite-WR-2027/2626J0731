/// A user-authored learning or accident-response note stored locally.
class LearningLogEntry {
  const LearningLogEntry({
    required this.id,
    this.topicId,
    required this.title,
    required this.notes,
    required this.category,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String? topicId;
  final String title;
  final String notes;
  final String category;
  final DateTime createdAt;
  final DateTime updatedAt;

  LearningLogEntry copyWith({
    String? id,
    String? topicId,
    bool clearTopicId = false,
    String? title,
    String? notes,
    String? category,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LearningLogEntry(
      id: id ?? this.id,
      topicId: clearTopicId ? null : (topicId ?? this.topicId),
      title: title ?? this.title,
      notes: notes ?? this.notes,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'topicId': topicId,
      'title': title,
      'notes': notes,
      'category': category,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory LearningLogEntry.fromJson(Map<String, dynamic> json) {
    final DateTime now = DateTime.now();
    return LearningLogEntry(
      id: json['id'] as String? ?? '',
      topicId: json['topicId'] as String?,
      title: json['title'] as String? ?? '',
      notes: json['notes'] as String? ?? '',
      category: json['category'] as String? ?? 'General',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ?? now,
      updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? '') ?? now,
    );
  }
}
