import 'package:flutter/material.dart';

import '../models/checklist_item.dart';

/// Displays a single checklist item with completion toggle (skeleton).
class ChecklistTile extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: checked,
      onChanged: (bool? value) => onChanged(value ?? false),
      title: Text(item.title),
      subtitle: Text(item.guidance),
    );
  }
}
