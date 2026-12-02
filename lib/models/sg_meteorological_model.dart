/// One row of SECTION G.
class MeteoRow {
  final String parameter;
  String min;
  String max;
  String avg;
  String remarks;
  MeteoRow({required this.parameter, this.min = '', this.max = '', this.avg = '', this.remarks = ''});

  bool get isFilled => [min, max, avg].every((s) => double.tryParse(s.trim()) != null);

  Map<String, dynamic> toJson() => {
        'parameter': parameter,
        'min': min,
        'max': max,
        'avg': avg,
        'remarks': remarks,
      };

  factory MeteoRow.fromJson(Map<String, dynamic> json) => MeteoRow(
        parameter: (json['parameter'] ?? '') as String,
        min: (json['min'] ?? '') as String,
        max: (json['max'] ?? '') as String,
        avg: (json['avg'] ?? '') as String,
        remarks: (json['remarks'] ?? '') as String,
      );
}

/// SECTION G data – Meteorological Summary.
class MeteorologicalModel {
  MeteorologicalModel();

  final MeteoRow temperature = MeteoRow(parameter: 'Temperature (°C)');
  final MeteoRow humidity = MeteoRow(parameter: 'Relative humidity (%)');
  List<MeteoRow> get rows => [temperature, humidity];

  Map<String, dynamic> toJson() => {
        'temperature': temperature.toJson(),
        'humidity': humidity.toJson(),
      };

  factory MeteorologicalModel.fromJson(Map<String, dynamic> json) {
    final model = MeteorologicalModel();
    if (json['temperature'] is Map<String, dynamic>) {
      final t = MeteoRow.fromJson(json['temperature'] as Map<String, dynamic>);
      model.temperature
        ..min = t.min
        ..max = t.max
        ..avg = t.avg
        ..remarks = t.remarks;
    }
    if (json['humidity'] is Map<String, dynamic>) {
      final h = MeteoRow.fromJson(json['humidity'] as Map<String, dynamic>);
      model.humidity
        ..min = h.min
        ..max = h.max
        ..avg = h.avg
        ..remarks = h.remarks;
    }
    return model;
  }
}
