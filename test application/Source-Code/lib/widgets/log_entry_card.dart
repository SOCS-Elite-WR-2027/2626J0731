import 'package:flutter/material.dart';

import '../models/learning_log_entry.dart';

/// Card summarizing a personal learning log entry (skeleton).
class LogEntryCard extends StatelessWidget {
  const LogEntryCard({
    super.key,
    required this.entry,
    this.onTap,
  });

  final LearningLogEntry entry;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(entry.title),
        subtitle: Text(entry.notes),
        onTap: onTap,
      ),
    );
  }
}
