import 'package:flutter/material.dart';

import '../app.dart';
import '../models/legal_topic.dart';
import '../state/app_state.dart';
import '../widgets/topic_card.dart';
import 'topic_detail_screen.dart';

/// Searchable, category-filtered legal awareness topics library.
class TopicsScreen extends StatefulWidget {
  const TopicsScreen({super.key});

  @override
  State<TopicsScreen> createState() => _TopicsScreenState();
}

class _TopicsScreenState extends State<TopicsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';
  bool _bookmarkedOnly = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<LegalTopic> _filterTopics(AppState appState) {
    final String query = _searchController.text.trim().toLowerCase();
    return appState.topics.where((LegalTopic topic) {
      if (_selectedCategory != 'All' && topic.category != _selectedCategory) {
        return false;
      }
      if (_bookmarkedOnly && !appState.isTopicBookmarked(topic.id)) {
        return false;
      }
      if (query.isEmpty) {
        return true;
      }
      return topic.title.toLowerCase().contains(query) ||
          topic.summary.toLowerCase().contains(query) ||
          topic.category.toLowerCase().contains(query) ||
          topic.keyPoints.any((String p) => p.toLowerCase().contains(query));
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    final ThemeData theme = Theme.of(context);
    final List<String> categories = <String>['All', ...appState.categories];
    final List<LegalTopic> filtered = _filterTopics(appState);

    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Search legal awareness topics...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchController.text.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        setState(() {});
                      },
                    ),
            ),
          ),
        ),
        SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: <Widget>[
              for (final String category in categories)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(category),
                    selected: _selectedCategory == category,
                    onSelected: (_) {
                      setState(() => _selectedCategory = category);
                    },
                  ),
                ),
              FilterChip(
                avatar: Icon(
                  _bookmarkedOnly ? Icons.bookmark : Icons.bookmark_border,
                  size: 16,
                ),
                label: const Text('Saved'),
                selected: _bookmarkedOnly,
                onSelected: (bool selected) {
                  setState(() => _bookmarkedOnly = selected);
                },
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
          child: Row(
            children: <Widget>[
              Text(
                filtered.length == 1
                    ? '1 topic'
                    : '${filtered.length} topics',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const Spacer(),
              Text(
                '${appState.learnedTopicsCount} of ${appState.topics.length} learned',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: filtered.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Icon(
                          Icons.search_off,
                          size: 48,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'No matching topics found',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Try clearing your search or selecting another category.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              _selectedCategory = 'All';
                              _bookmarkedOnly = false;
                            });
                          },
                          child: const Text('Reset filters'),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                  itemCount: filtered.length,
                  itemBuilder: (BuildContext context, int index) {
                    final LegalTopic topic = filtered[index];
                    return TopicCard(
                      topic: topic,
                      isCompleted: appState.isTopicCompleted(topic.id),
                      isBookmarked: appState.isTopicBookmarked(topic.id),
                      onBookmarkToggle: () =>
                          appState.toggleTopicBookmarked(topic.id),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => TopicDetailScreen(topic: topic),
                          ),
                        );
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }
}
