import 'package:flutter/material.dart';

import '../app.dart';
import '../core/theme/app_colors.dart';
import '../core/widgets/disclaimer_banner.dart';
import '../core/widgets/section_header.dart';
import '../models/legal_topic.dart';
import '../state/app_state.dart';
import '../widgets/progress_overview_card.dart';
import '../widgets/topic_card.dart';
import 'log_entry_sheet.dart';
import 'topic_detail_screen.dart';

/// Emergency-first Home dashboard with progress summary and quick shortcuts.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.onNavigateTab});

  final ValueChanged<int>? onNavigateTab;

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    final ThemeData theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;

    final int totalTopics = appState.topics.length;
    final int learnedTopics = appState.learnedTopicsCount;
    final int totalChecklist = appState.checklistItems.length;
    final int checkedChecklist = appState.checkedChecklistCount;

    LegalTopic? featuredTopic;
    for (final LegalTopic topic in appState.topics) {
      if (!appState.isTopicCompleted(topic.id)) {
        featuredTopic = topic;
        break;
      }
    }
    featuredTopic ??= appState.topics.isNotEmpty ? appState.topics.first : null;

    final Color errorBg =
        isDark ? AppColors.errorBgDark : AppColors.errorBgLight;
    final Color errorAccent =
        isDark ? AppColors.errorDark : AppColors.errorLight;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        // Emergency-first priority card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: errorBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: errorAccent),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Icon(Icons.shield_outlined, color: errorAccent, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'In an active emergency?',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: errorAccent,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Move to a safe area, turn on hazard lights, and contact your local emergency number immediately (e.g., 112 / 911 / 999).',
                      style: theme.textTheme.bodySmall?.copyWith(height: 1.4),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        const DisclaimerBanner(),
        const SizedBox(height: 16),
        ProgressOverviewCard(
          learnedCount: learnedTopics,
          totalTopics: totalTopics,
          checkedCount: checkedChecklist,
          totalChecklist: totalChecklist,
          completedSessionsCount: appState.progress.completedSessionsCount,
        ),
        const SizedBox(height: 20),
        const SectionHeader(title: 'Quick Actions'),
        const SizedBox(height: 10),
        Row(
          children: <Widget>[
            Expanded(
              child: _QuickActionCard(
                icon: Icons.menu_book_outlined,
                label: 'Topics',
                subtitle: '$totalTopics guides',
                onTap: () => onNavigateTab?.call(1),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _QuickActionCard(
                icon: Icons.checklist_outlined,
                label: 'Checklist',
                subtitle: '$checkedChecklist/$totalChecklist done',
                onTap: () => onNavigateTab?.call(2),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _QuickActionCard(
                icon: Icons.note_add_outlined,
                label: 'Add Note',
                subtitle: '${appState.logs.length} saved',
                onTap: () => showLogEntrySheet(context),
              ),
            ),
          ],
        ),
        if (featuredTopic != null) ...<Widget>[
          const SizedBox(height: 20),
          SectionHeader(
            title: learnedTopics < totalTopics
                ? 'Recommended Next'
                : 'Featured Guide',
            trailing: TextButton(
              onPressed: () => onNavigateTab?.call(1),
              child: const Text('View all'),
            ),
          ),
          const SizedBox(height: 6),
          TopicCard(
            topic: featuredTopic,
            isCompleted: appState.isTopicCompleted(featuredTopic.id),
            isBookmarked: appState.isTopicBookmarked(featuredTopic.id),
            onBookmarkToggle: () =>
                appState.toggleTopicBookmarked(featuredTopic!.id),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => TopicDetailScreen(topic: featuredTopic!),
                ),
              );
            },
          ),
        ],
        const SizedBox(height: 12),
        const SectionHeader(title: 'Checklist Status'),
        const SizedBox(height: 8),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(color: theme.colorScheme.outlineVariant),
          ),
          child: ListTile(
            leading: Icon(
              checkedChecklist == totalChecklist && totalChecklist > 0
                  ? Icons.task_alt
                  : Icons.playlist_add_check,
              color: theme.colorScheme.primary,
            ),
            title: Text(
              checkedChecklist == totalChecklist && totalChecklist > 0
                  ? 'All response steps checked'
                  : 'Accident response checklist',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(
              '4 phases covering safety, evidence, reporting, and follow-up.',
              style: theme.textTheme.bodySmall,
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => onNavigateTab?.call(2),
          ),
        ),
      ],
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String subtitle;
  final VoidCallback onTap;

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
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
          child: Column(
            children: <Widget>[
              Icon(icon, color: theme.colorScheme.primary, size: 24),
              const SizedBox(height: 8),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
