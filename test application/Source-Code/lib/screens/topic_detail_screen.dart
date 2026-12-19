import 'package:flutter/material.dart';

import '../models/legal_topic.dart';

/// Detailed view for a single legal awareness topic (skeleton; expanded in M4).
class TopicDetailScreen extends StatelessWidget {
  const TopicDetailScreen({super.key, required this.topic});

  final LegalTopic topic;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(topic.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(topic.summary),
      ),
    );
  }
}
