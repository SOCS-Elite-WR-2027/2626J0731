import 'package:flutter/material.dart';

import '../app.dart';
import '../core/theme/app_colors.dart';
import '../core/widgets/disclaimer_banner.dart';
import '../core/widgets/section_header.dart';
import '../core/widgets/status_badge.dart';
import '../models/legal_topic.dart';
import '../state/app_state.dart';
import 'log_entry_sheet.dart';

/// Detailed educational guide for a single legal awareness topic.
class TopicDetailScreen extends StatelessWidget {
  const TopicDetailScreen({super.key, required this.topic});

  final LegalTopic topic;

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    final ThemeData theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;
    final bool isCompleted = appState.isTopicCompleted(topic.id);
    final bool isBookmarked = appState.isTopicBookmarked(topic.id);

    final Color successColor =
        isDark ? AppColors.successDark : AppColors.successLight;
    final Color successBg =
        isDark ? AppColors.successBgDark : AppColors.successBgLight;
    final Color errorColor =
        isDark ? AppColors.errorDark : AppColors.errorLight;
    final Color errorBg =
        isDark ? AppColors.errorBgDark : AppColors.errorBgLight;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Topic Guide'),
        actions: <Widget>[
          IconButton(
            tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark topic',
            icon: Icon(
              isBookmarked ? Icons.bookmark : Icons.bookmark_border,
            ),
            onPressed: () => appState.toggleTopicBookmarked(topic.id),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: <Widget>[
              StatusBadge(
                label: topic.category,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
                foregroundColor: theme.colorScheme.primary,
              ),
              StatusBadge(
                label: '${topic.readMinutes} min read',
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
                foregroundColor: theme.colorScheme.onSurfaceVariant,
                icon: Icons.schedule,
              ),
              if (isCompleted)
                StatusBadge(
                  label: 'Learned',
                  backgroundColor: successBg,
                  foregroundColor: successColor,
                  icon: Icons.check_circle_outline,
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            topic.title,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            topic.summary,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: <Widget>[
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => appState.toggleTopicCompleted(topic.id),
                  icon: Icon(
                    isCompleted ? Icons.check_circle : Icons.check_circle_outline,
                  ),
                  label: Text(isCompleted ? 'Learned' : 'Mark as Learned'),
                  style: isCompleted
                      ? FilledButton.styleFrom(
                          backgroundColor: successColor,
                          foregroundColor: isDark ? Colors.black : Colors.white,
                        )
                      : null,
                ),
              ),
              const SizedBox(width: 10),
              OutlinedButton.icon(
                onPressed: () => showLogEntrySheet(
                  context,
                  initialTopicId: topic.id,
                  initialCategory: topic.category,
                ),
                icon: const Icon(Icons.note_add_outlined),
                label: const Text('Add Note'),
              ),
            ],
          ),
          if (topic.keyPoints.isNotEmpty) ...<Widget>[
            const SizedBox(height: 20),
            const SectionHeader(title: 'Key Points'),
            const SizedBox(height: 8),
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(color: theme.colorScheme.outlineVariant),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: topic.keyPoints
                      .map((String point) => _BulletLine(text: point))
                      .toList(),
                ),
              ),
            ),
          ],
          if (topic.dos.isNotEmpty) ...<Widget>[
            const SizedBox(height: 20),
            const SectionHeader(title: "Do's"),
            const SizedBox(height: 8),
            _ToneListCard(
              backgroundColor: successBg,
              accentColor: successColor,
              icon: Icons.check_circle_outline,
              items: topic.dos,
            ),
          ],
          if (topic.donts.isNotEmpty) ...<Widget>[
            const SizedBox(height: 16),
            const SectionHeader(title: "Don'ts"),
            const SizedBox(height: 8),
            _ToneListCard(
              backgroundColor: errorBg,
              accentColor: errorColor,
              icon: Icons.cancel_outlined,
              items: topic.donts,
            ),
          ],
          if (topic.glossary.isNotEmpty) ...<Widget>[
            const SizedBox(height: 20),
            const SectionHeader(title: 'Plain-Language Glossary'),
            const SizedBox(height: 8),
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(color: theme.colorScheme.outlineVariant),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    for (int i = 0; i < topic.glossary.length; i++) ...<Widget>[
                      Text(
                        topic.glossary[i].term,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        topic.glossary[i].definition,
                        style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
                      ),
                      if (i < topic.glossary.length - 1)
                        const Divider(height: 20),
                    ],
                  ],
                ),
              ),
            ),
          ],
          if (topic.references.isNotEmpty) ...<Widget>[
            const SizedBox(height: 20),
            const SectionHeader(title: 'Topic References'),
            const SizedBox(height: 8),
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(color: theme.colorScheme.outlineVariant),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: topic.references
                      .map(
                        (String ref) => _BulletLine(
                          text: ref,
                          icon: Icons.menu_book_outlined,
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ],
          const SizedBox(height: 20),
          const DisclaimerBanner(),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _BulletLine extends StatelessWidget {
  const _BulletLine({
    required this.text,
    this.icon = Icons.circle,
  });

  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isDot = icon == Icons.circle;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: EdgeInsets.only(top: isDot ? 7 : 3),
            child: Icon(
              icon,
              size: isDot ? 6 : 16,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
            ),
          ),
        ],
      ),
    );
  }
}

class _ToneListCard extends StatelessWidget {
  const _ToneListCard({
    required this.backgroundColor,
    required this.accentColor,
    required this.icon,
    required this.items,
  });

  final Color backgroundColor;
  final Color accentColor;
  final IconData icon;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accentColor.withAlpha(120)),
      ),
      child: Column(
        children: <Widget>[
          for (int i = 0; i < items.length; i++)
            Padding(
              padding: EdgeInsets.only(bottom: i == items.length - 1 ? 0 : 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Icon(icon, size: 18, color: accentColor),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      items[i],
                      style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
