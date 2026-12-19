import 'package:flutter/material.dart';

import '../app.dart';
import '../core/theme/app_colors.dart';
import '../core/widgets/disclaimer_banner.dart';
import '../core/widgets/status_badge.dart';
import '../models/checklist_item.dart';
import '../state/app_state.dart';
import '../widgets/checklist_tile.dart';

/// Four-phase interactive accident response checklist.
class ChecklistScreen extends StatelessWidget {
  const ChecklistScreen({super.key});

  Future<void> _confirmReset(BuildContext context, AppState appState) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Reset checklist?'),
          content: const Text(
            'This will uncheck all currently selected response items. Your saved session count will stay unchanged.',
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Reset'),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      await appState.resetChecklist();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Checklist reset.')),
        );
      }
    }
  }

  Future<void> _saveSession(BuildContext context, AppState appState) async {
    await appState.saveChecklistSession();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Checklist session saved (${appState.progress.completedSessionsCount} total).',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    final ThemeData theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;
    final Color successColor =
        isDark ? AppColors.successDark : AppColors.successLight;
    final Color successBg =
        isDark ? AppColors.successBgDark : AppColors.successBgLight;

    final List<String> phases = appState.checklistPhases;
    final int total = appState.checklistItems.length;
    final int checked = appState.checkedChecklistCount;
    final double ratio = total == 0 ? 0.0 : (checked / total).clamp(0.0, 1.0);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: theme.colorScheme.outlineVariant),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        'Response Progress',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    StatusBadge(
                      label: '$checked / $total',
                      backgroundColor: successBg,
                      foregroundColor: successColor,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: ratio,
                    minHeight: 8,
                    color: successColor,
                    backgroundColor: theme.colorScheme.surfaceContainerHighest,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: checked == 0
                            ? null
                            : () => _saveSession(context, appState),
                        icon: const Icon(Icons.bookmark_added_outlined),
                        label: const Text('Save Session'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    OutlinedButton.icon(
                      onPressed: checked == 0
                          ? null
                          : () => _confirmReset(context, appState),
                      icon: const Icon(Icons.restart_alt),
                      label: const Text('Reset'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        for (int phaseIndex = 0; phaseIndex < phases.length; phaseIndex++) ...<Widget>[
          _PhaseCard(
            phaseNumber: phaseIndex + 1,
            phaseTitle: phases[phaseIndex],
            items: appState.itemsForPhase(phases[phaseIndex]),
            appState: appState,
          ),
          const SizedBox(height: 14),
        ],
        const DisclaimerBanner(),
        const SizedBox(height: 16),
      ],
    );
  }
}

class _PhaseCard extends StatelessWidget {
  const _PhaseCard({
    required this.phaseNumber,
    required this.phaseTitle,
    required this.items,
    required this.appState,
  });

  final int phaseNumber;
  final String phaseTitle;
  final List<ChecklistItem> items;
  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final int doneCount = items
        .where((ChecklistItem item) => appState.isChecklistItemChecked(item.id))
        .length;

    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            color: theme.colorScheme.surfaceContainerHighest,
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    'Phase $phaseNumber: $phaseTitle',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
                Text(
                  '$doneCount/${items.length}',
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
          for (int i = 0; i < items.length; i++) ...<Widget>[
            ChecklistTile(
              item: items[i],
              checked: appState.isChecklistItemChecked(items[i].id),
              onChanged: (_) => appState.toggleChecklistItem(items[i].id),
            ),
            if (i < items.length - 1) const Divider(height: 1),
          ],
        ],
      ),
    );
  }
}
