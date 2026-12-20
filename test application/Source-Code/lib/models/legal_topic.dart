/// A glossary term displayed on a topic detail view.
class GlossaryTerm {
  const GlossaryTerm({
    required this.term,
    required this.definition,
  });

  final String term;
  final String definition;
}

/// Educational legal awareness topic bundled offline with the app.
class LegalTopic {
  const LegalTopic({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required this.readMinutes,
    this.keyPoints = const <String>[],
    this.dos = const <String>[],
    this.donts = const <String>[],
    this.references = const <String>[],
    this.glossary = const <GlossaryTerm>[],
  });

  final String id;
  final String title;
  final String category;
  final String summary;
  final int readMinutes;
  final List<String> keyPoints;
  final List<String> dos;
  final List<String> donts;
  final List<String> references;
  final List<GlossaryTerm> glossary;
}
