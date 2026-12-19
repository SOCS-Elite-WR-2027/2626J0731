import 'package:flutter/material.dart';

import '../app.dart';
import '../core/theme/app_colors.dart';
import '../core/widgets/section_header.dart';
import '../models/learning_log_entry.dart';
import '../models/legal_topic.dart';
import '../state/app_state.dart';
import '../widgets/log_entry_card.dart';
import 'log_entry_sheet.dart';
import 'topic_detail_screen.dart';

/// Progress statistics, bookmarks, personal learning log, and theme settings.
class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  Future<void> _confirmDelete(
    BuildContext context,
    AppState appState,
    LearningLogEntry entry,
  ) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Delete note?'),
          content: Text('Delete "${entry.title}" from your learning log?'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      await appState.deleteLogEntry(entry.id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Note deleted.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    final ThemeData theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;
    final Color successColor =
        isDark ? AppColors.successDark : AppColors.successLight;

    final List<LegalTopic> bookmarks = appState.bookmarkedTopics;
    final List<LearningLogEntry> logs = appState.logs;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        const SectionHeader(title: 'Overview'),
        const SizedBox(height: 10),
        Row(
          children: <Widget>[
            Expanded(
              child: _StatCard(
                label: 'Learned',
                value:
                    '${appState.learnedTopicsCount}/${appState.topics.length}',
                icon: Icons.school_outlined,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _StatCard(
                label: 'Bookmarks',
                value: '${appState.bookmarkedTopicsCount}',
                icon: Icons.bookmark_outline,
                color: theme.colorScheme.secondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: <Widget>[
            Expanded(
              child: _StatCard(
                label: 'Checklist',
                value:
                    '${appState.checkedChecklistCount}/${appState.checklistItems.length}',
                icon: Icons.checklist,
                color: successColor,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _StatCard(
                label: 'Sessions',
                value: '${appState.progress.completedSessionsCount}',
                icon: Icons.verified_outlined,
                color: successColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        const SectionHeader(title: 'Appearance'),
        const SizedBox(height: 10),
        SegmentedButton<ThemeMode>(
          segments: const <ButtonSegment<ThemeMode>>[
            ButtonSegment<ThemeMode>(
              value: ThemeMode.system,
              label: Text('System'),
              icon: Icon(Icons.brightness_auto),
            ),
            ButtonSegment<ThemeMode>(
              value: ThemeMode.light,
              label: Text('Light'),
              icon: Icon(Icons.light_mode_outlined),
            ),
            ButtonSegment<ThemeMode>(
              value: ThemeMode.dark,
              label: Text('Dark'),
              icon: Icon(Icons.dark_mode_outlined),
            ),
          ],
          selected: <ThemeMode>{appState.themeMode},
          onSelectionChanged: (Set<ThemeMode> selection) {
            appState.setThemeMode(selection.first);
          },
        ),
        const SizedBox(height: 22),
        SectionHeader(
          title: 'Bookmarked Topics (${bookmarks.length})',
        ),
        const SizedBox(height: 8),
        if (bookmarks.isEmpty)
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(color: theme.colorScheme.outlineVariant),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                'No bookmarks yet. Tap the bookmark icon on any topic guide to save it for quick access.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          )
        else
          Card(
            elevation: 0,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(color: theme.colorScheme.outlineVariant),
            ),
            child: Column(
              children: <Widget>[
                for (int i = 0; i < bookmarks.length; i++) ...<Widget>[
                  ListTile(
                    leading: Icon(
                      Icons.bookmark,
                      color: theme.colorScheme.secondary,
                    ),
                    title: Text(bookmarks[i].title),
                    subtitle: Text(bookmarks[i].category),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              TopicDetailScreen(topic: bookmarks[i]),
                        ),
                      );
                    },
                  ),
                  if (i < bookmarks.length - 1) const Divider(height: 1),
                ],
              ],
            ),
          ),
        const SizedBox(height: 22),
        SectionHeader(
          title: 'Personal Learning Log',
          trailing: FilledButton.tonalIcon(
            onPressed: () => showLogEntrySheet(context),
            icon: const Icon(Icons.add, size: 18),
            label: const Text('New Note'),
          ),
        ),
        const SizedBox(height: 10),
        if (logs.isEmpty)
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(color: theme.colorScheme.outlineVariant),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: <Widget>[
                  Icon(
                    Icons.edit_note_outlined,
                    size: 36,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'No notes saved yet',
                    style: theme.textTheme.titleSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Record key takeaways, reference numbers, or questions offline.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          for (final LearningLogEntry entry in logs)
            LogEntryCard(
              entry: entry,
              linkedTopicTitle: appState.topicById(entry.topicId)?.title,
              onEdit: () => showLogEntrySheet(context, existing: entry),
              onDelete: () => _confirmDelete(context, appState, entry),
            ),
        const SizedBox(height: 16),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 8),
            Text(
              value,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
