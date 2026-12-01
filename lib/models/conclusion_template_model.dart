/// Template segments and blank labels used to render Section I conclusions.
class ConclusionTemplate {
  /// Plain strings are literal text; strings starting with '{' and ending
  /// with '}' are blanks keyed by name.
  final List<String> segments;
  final Map<String, String> labels;

  const ConclusionTemplate(this.segments, this.labels);
}
