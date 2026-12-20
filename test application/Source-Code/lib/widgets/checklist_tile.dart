import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/widgets/status_badge.dart';
import '../models/checklist_item.dart';

/// Displays a single checklist item with completion toggle and expandable guidance.
class ChecklistTile extends StatefulWidget {
  const ChecklistTile({
    super.key,
    required this.item,
    required this.checked,
    required this.onChanged,
  });

  final ChecklistItem item;
  final bool checked;
  final ValueChanged<bool> onChanged;

  @override
  State<ChecklistTile> createState() => _ChecklistTileState();
}

class _ChecklistTileState extends State<ChecklistTile> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;
    final Color successColor =
        isDark ? AppColors.successDark : AppColors.successLight;
    final Color warningBg =
        isDark ? AppColors.warningBgDark : AppColors.warningBgLight;
    final Color warningAccent =
        isDark ? AppColors.secondaryDark : AppColors.secondaryLight;

    return Column(
      children: <Widget>[
        InkWell(
          onTap: () => widget.onChanged(!widget.checked),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Checkbox(
                  value: widget.checked,
                  activeColor: successColor,
                  onChanged: (bool? value) =>
                      widget.onChanged(value ?? false),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          widget.item.title,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w500,
                            decoration: widget.checked
                                ? TextDecoration.lineThrough
                                : null,
                            color: widget.checked
                                ? theme.colorScheme.onSurfaceVariant
                                : theme.colorScheme.onSurface,
                          ),
                        ),
                        if (widget.item.isRequired) ...<Widget>[
                          const SizedBox(height: 6),
                          StatusBadge(
                            label: 'Key step',
                            backgroundColor: warningBg,
                            foregroundColor: warningAccent,
                          ),
                        ],
                        if (_expanded) ...<Widget>[
                          const SizedBox(height: 8),
                          Text(
                            widget.item.guidance,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                IconButton(
                  tooltip: _expanded ? 'Hide guidance' : 'Show guidance',
                  icon: Icon(
                    _expanded ? Icons.expand_less : Icons.expand_more,
                  ),
                  onPressed: () {
                    setState(() => _expanded = !_expanded);
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
