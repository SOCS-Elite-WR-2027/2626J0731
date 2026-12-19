import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Displays the non-legal-advice educational disclaimer banner.
class DisclaimerBanner extends StatelessWidget {
  const DisclaimerBanner({
    super.key,
    this.text =
        'Educational awareness guidance only — not formal legal advice. Follow local laws and emergency instructions.',
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color background =
        isDark ? AppColors.warningBgDark : AppColors.warningBgLight;
    final Color accent =
        isDark ? AppColors.secondaryDark : AppColors.secondaryLight;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accent),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(Icons.info_outline, color: accent, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
