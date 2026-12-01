/// One parameter row of SECTION E.
class GravimetricRow {
  final String parameter;
  String sensorAvg;
  String bamAvg;
  String gravimetric;
  String sensorVsGravPct;
  String bamVsGravPct;
  GravimetricRow({
    required this.parameter,
    this.sensorAvg = '',
    this.bamAvg = '',
    this.gravimetric = '',
    this.sensorVsGravPct = '',
    this.bamVsGravPct = '',
  });

  bool get isFilled =>
      [sensorAvg, bamAvg, gravimetric, sensorVsGravPct, bamVsGravPct].every((s) => double.tryParse(s.trim()) != null);
}

/// SECTION E data – 8-Hour Comparison with Gravimetric Reference.
class GravimetricModel {
  final GravimetricRow pm10 = GravimetricRow(parameter: 'PM10 (RDS)');
  final GravimetricRow pm25 = GravimetricRow(parameter: 'PM2.5 (FPS)');
  String nablReportNo;
  bool resultsEntered;
  bool provisional;
  bool notApplicable;

  GravimetricModel({
    this.nablReportNo = '',
    this.resultsEntered = false,
    this.provisional = false,
    this.notApplicable = false,
  });

  List<GravimetricRow> get rows => [pm10, pm25];
}
