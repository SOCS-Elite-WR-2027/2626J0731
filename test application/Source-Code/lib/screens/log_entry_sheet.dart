import 'package:flutter/material.dart';

import '../models/learning_log_entry.dart';

/// Modal bottom sheet to add or edit a personal learning log entry (skeleton; expanded in M6).
class LogEntrySheet extends StatelessWidget {
  const LogEntrySheet({super.key, this.existing});

  final LearningLogEntry? existing;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          existing == null
              ? 'New learning log entry — coming in M6.'
              : 'Edit learning log entry — coming in M6.',
        ),
      ),
    );
  }
}
