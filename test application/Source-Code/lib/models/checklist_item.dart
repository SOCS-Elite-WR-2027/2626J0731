/// A single actionable item in the accident response checklist.
class ChecklistItem {
  const ChecklistItem({
    required this.id,
    required this.phase,
    required this.title,
    required this.guidance,
    this.isRequired = false,
  });

  final String id;
  final String phase;
  final String title;
  final String guidance;
  final bool isRequired;
}
