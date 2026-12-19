import 'package:flutter/material.dart';

import '../app.dart';
import '../models/learning_log_entry.dart';
import '../models/legal_topic.dart';
import '../state/app_state.dart';

/// Opens [LogEntrySheet] as a scrollable, keyboard-aware modal bottom sheet.
Future<void> showLogEntrySheet(
  BuildContext context, {
  LearningLogEntry? existing,
  String? initialTopicId,
  String? initialCategory,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => LogEntrySheet(
      existing: existing,
      initialTopicId: initialTopicId,
      initialCategory: initialCategory,
    ),
  );
}

/// Modal bottom sheet to add or edit a personal learning log entry.
class LogEntrySheet extends StatefulWidget {
  const LogEntrySheet({
    super.key,
    this.existing,
    this.initialTopicId,
    this.initialCategory,
  });

  final LearningLogEntry? existing;
  final String? initialTopicId;
  final String? initialCategory;

  @override
  State<LogEntrySheet> createState() => _LogEntrySheetState();
}

class _LogEntrySheetState extends State<LogEntrySheet> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _notesController;
  late String _selectedCategory;
  String? _selectedTopicId;
  bool _saving = false;

  static const List<String> _defaultCategories = <String>[
    'General',
    'Scene Safety',
    'Evidence',
    'Reporting',
    'Legal Concepts',
    'Vulnerable Users',
    'Follow-Up',
  ];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.existing?.title ?? '');
    _notesController = TextEditingController(text: widget.existing?.notes ?? '');
    final String candidateCategory =
        widget.existing?.category ?? widget.initialCategory ?? 'General';
    _selectedCategory = _defaultCategories.contains(candidateCategory)
        ? candidateCategory
        : 'General';
    _selectedTopicId = widget.existing?.topicId ?? widget.initialTopicId;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _submit(AppState appState) async {
    if (!_formKey.currentState!.validate() || _saving) {
      return;
    }
    setState(() => _saving = true);

    final LearningLogEntry? existing = widget.existing;
    if (existing == null) {
      await appState.addLogEntry(
        topicId: _selectedTopicId,
        title: _titleController.text,
        notes: _notesController.text,
        category: _selectedCategory,
      );
    } else {
      await appState.updateLogEntry(
        existing.copyWith(
          topicId: _selectedTopicId,
          clearTopicId: _selectedTopicId == null,
          title: _titleController.text,
          notes: _notesController.text,
          category: _selectedCategory,
        ),
      );
    }

    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    final ThemeData theme = Theme.of(context);
    final double bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final bool validTopicId = _selectedTopicId == null ||
        appState.topics.any((LegalTopic t) => t.id == _selectedTopicId);
    final String? effectiveTopicId = validTopicId ? _selectedTopicId : null;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + bottomInset),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                widget.existing == null
                    ? 'New Learning Note'
                    : 'Edit Learning Note',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _titleController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  hintText: 'e.g., Police report reference reminder',
                ),
                validator: (String? value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a short title.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'Category',
                ),
                items: _defaultCategories
                    .map(
                      (String cat) => DropdownMenuItem<String>(
                        value: cat,
                        child: Text(cat),
                      ),
                    )
                    .toList(),
                onChanged: (String? value) {
                  if (value != null) {
                    setState(() => _selectedCategory = value);
                  }
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String?>(
                value: effectiveTopicId,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Linked topic (optional)',
                ),
                items: <DropdownMenuItem<String?>>[
                  const DropdownMenuItem<String?>(
                    value: null,
                    child: Text('None'),
                  ),
                  ...appState.topics.map(
                    (LegalTopic topic) => DropdownMenuItem<String?>(
                      value: topic.id,
                      child: Text(
                        topic.title,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
                onChanged: (String? value) {
                  setState(() => _selectedTopicId = value);
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _notesController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Notes',
                  hintText:
                      'Record what you learned, reference numbers, or questions to follow up on.',
                  alignLabelWithHint: true,
                ),
                validator: (String? value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your note details.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 18),
              Row(
                children: <Widget>[
                  Expanded(
                    child: OutlinedButton(
                      onPressed:
                          _saving ? null : () => Navigator.of(context).pop(),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _saving ? null : () => _submit(appState),
                      icon: const Icon(Icons.save_outlined),
                      label: Text(widget.existing == null ? 'Save' : 'Update'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
