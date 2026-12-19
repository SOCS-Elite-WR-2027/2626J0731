import 'package:flutter/material.dart';

import '../models/legal_topic.dart';

/// Card displaying a legal awareness topic summary (skeleton).
class TopicCard extends StatelessWidget {
  const TopicCard({
    super.key,
    required this.topic,
    this.onTap,
  });

  final LegalTopic topic;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(topic.title),
        subtitle: Text(topic.summary),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
