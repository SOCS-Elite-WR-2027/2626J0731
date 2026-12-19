import 'package:flutter/material.dart';

import '../core/widgets/disclaimer_banner.dart';
import '../core/widgets/section_header.dart';

/// Home dashboard tab (skeleton; expanded in M3).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const <Widget>[
        DisclaimerBanner(),
        SizedBox(height: 16),
        SectionHeader(title: 'Accident Response Guidance'),
        SizedBox(height: 8),
        Text(
          'Legal Awareness scaffold is ready. Seeded topics, checklist, and progress tracking will be implemented in M1–M6.',
        ),
      ],
    );
  }
}
