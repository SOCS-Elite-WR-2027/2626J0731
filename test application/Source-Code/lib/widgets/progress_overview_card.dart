import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/widgets/status_badge.dart';

/// Overview card showing learned topics, checklist progress, and saved sessions.
class ProgressOverviewCard extends StatelessWidget {
  const ProgressOverviewCard({
    super.key,
    required this.learnedCount,
    required this.totalTopics,
    required this.checkedCount,
    required this.totalChecklist,
    this.completedSessionsCount = 0,
  });

  final int learnedCount;
  final int totalTopics;
  final int checkedCount;
  final int totalChecklist;
  final int completedSessionsCount;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;
    final Color successColor =
        isDark ? AppColors.successDark : AppColors.successLight;
    final Color successBg =
        isDark ? AppColors.successBgDark : AppColors.successBgLight;

    final double topicRatio =
        totalTopics == 0 ? 0.0 : (learnedCount / totalTopics).clamp(0.0, 1.0);
    final double checklistRatio = totalChecklist == 0
        ? 0.0
        : (checkedCount / totalChecklist).clamp(0.0, 1.0);

    return Card(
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
                    'Learning Progress',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                StatusBadge(
                  label: completedSessionsCount == 1
                      ? '1 session'
                      : '$completedSessionsCount sessions',
                  backgroundColor: successBg,
                  foregroundColor: successColor,
                  icon: Icons.verified_outlined,
                ),
              ],
            ),
            const SizedBox(height: 16),
            _ProgressRow(
              label: 'Topics learned',
              valueText: '$learnedCount / $totalTopics',
              ratio: topicRatio,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(height: 12),
            _ProgressRow(
              label: 'Checklist completed',
              valueText: '$checkedCount / $totalChecklist',
              ratio: checklistRatio,
              color: successColor,
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressRow extends StatelessWidget {
  const _ProgressRow({
    required this.label,
    required this.valueText,
    required this.ratio,
    required this.color,
  });

  final String label;
  final String valueText;
  final double ratio;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(label, style: theme.textTheme.bodyMedium),
            Text(
              valueText,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: ratio,
            minHeight: 8,
            color: color,
            backgroundColor: theme.colorScheme.surfaceContainerHighest,
          ),
        ),
      ],
    );
  }
}
