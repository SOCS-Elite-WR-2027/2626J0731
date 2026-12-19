import 'package:flutter/material.dart';

/// Overview card showing learned topics and checklist completion (skeleton).
class ProgressOverviewCard extends StatelessWidget {
  const ProgressOverviewCard({
    super.key,
    required this.learnedCount,
    required this.totalTopics,
    required this.checkedCount,
    required this.totalChecklist,
  });

  final int learnedCount;
  final int totalTopics;
  final int checkedCount;
  final int totalChecklist;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Learning Progress',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text('Topics learned: $learnedCount / $totalTopics'),
            Text('Checklist completed: $checkedCount / $totalChecklist'),
          ],
        ),
      ),
    );
  }
}
