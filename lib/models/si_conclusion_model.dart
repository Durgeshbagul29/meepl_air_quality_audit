/// SECTION I data – Conclusion.
class ConclusionModel {
  String? selected; // one of AppConstants.conclusionOptions
  final Map<String, Map<String, String>> values; // option -> blank key -> value
  String recheck; // '' | No | Yes...
  final Set<String> corrective;
  String otherCorrective;

  ConclusionModel({
    this.selected,
    Map<String, Map<String, String>>? values,
    this.recheck = '',
    Set<String>? corrective,
    this.otherCorrective = '',
  })  : values = values ?? <String, Map<String, String>>{},
        corrective = corrective ?? <String>{};

  String valueOf(String option, String key) => values[option]?[key] ?? '';

  void setValue(String option, String key, String v) {
    values.putIfAbsent(option, () => <String, String>{})[key] = v;
  }
}
