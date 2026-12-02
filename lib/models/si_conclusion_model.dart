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

  Map<String, dynamic> toJson() => {
        'selected': selected,
        'values': values,
        'recheck': recheck,
        'corrective': corrective.toList(),
        'otherCorrective': otherCorrective,
      };

  factory ConclusionModel.fromJson(Map<String, dynamic> json) {
    final rawValues = json['values'];
    final parsedValues = <String, Map<String, String>>{};
    if (rawValues is Map) {
      for (final entry in rawValues.entries) {
        if (entry.value is Map) {
          parsedValues[entry.key.toString()] = (entry.value as Map).map(
            (k, v) => MapEntry(k.toString(), v?.toString() ?? ''),
          );
        }
      }
    }
    return ConclusionModel(
      selected: json['selected'] as String?,
      values: parsedValues,
      recheck: (json['recheck'] ?? '') as String,
      corrective: (json['corrective'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toSet(),
      otherCorrective: (json['otherCorrective'] ?? '') as String,
    );
  }
}
