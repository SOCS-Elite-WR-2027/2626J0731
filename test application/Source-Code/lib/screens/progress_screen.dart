import 'package:flutter/material.dart';

/// Progress stats, bookmarks, personal log, and theme tab (skeleton; expanded in M6).
class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Text('Progress & learning log — coming in M6.'),
      ),
    );
  }
}
