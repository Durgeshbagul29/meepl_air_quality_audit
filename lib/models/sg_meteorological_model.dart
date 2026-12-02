/// One row of SECTION G.
class MeteoRow {
  final String parameter;
  String min;
  String max;
  String avg;
  String remarks;
  MeteoRow({required this.parameter, this.min = '', this.max = '', this.avg = '', this.remarks = ''});

  bool get isFilled => [min, max, avg].every((s) => double.tryParse(s.trim()) != null);
}

/// SECTION G data – Meteorological Summary.
class MeteorologicalModel {
  final MeteoRow temperature = MeteoRow(parameter: 'Temperature (°C)');
  final MeteoRow humidity = MeteoRow(parameter: 'Relative humidity (%)');
  List<MeteoRow> get rows => [temperature, humidity];
}
