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

  Map<String, dynamic> toJson() => {
        'parameter': parameter,
        'sensorAvg': sensorAvg,
        'bamAvg': bamAvg,
        'gravimetric': gravimetric,
        'sensorVsGravPct': sensorVsGravPct,
        'bamVsGravPct': bamVsGravPct,
      };

  factory GravimetricRow.fromJson(Map<String, dynamic> json) => GravimetricRow(
        parameter: (json['parameter'] ?? '') as String,
        sensorAvg: (json['sensorAvg'] ?? '') as String,
        bamAvg: (json['bamAvg'] ?? '') as String,
        gravimetric: (json['gravimetric'] ?? '') as String,
        sensorVsGravPct: (json['sensorVsGravPct'] ?? '') as String,
        bamVsGravPct: (json['bamVsGravPct'] ?? '') as String,
      );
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

  Map<String, dynamic> toJson() => {
        'pm10': pm10.toJson(),
        'pm25': pm25.toJson(),
        'nablReportNo': nablReportNo,
        'resultsEntered': resultsEntered,
        'provisional': provisional,
        'notApplicable': notApplicable,
      };

  factory GravimetricModel.fromJson(Map<String, dynamic> json) {
    final model = GravimetricModel(
      nablReportNo: (json['nablReportNo'] ?? '') as String,
      resultsEntered: (json['resultsEntered'] ?? false) as bool,
      provisional: (json['provisional'] ?? false) as bool,
      notApplicable: (json['notApplicable'] ?? false) as bool,
    );
    if (json['pm10'] is Map<String, dynamic>) {
      final p = GravimetricRow.fromJson(json['pm10'] as Map<String, dynamic>);
      model.pm10
        ..sensorAvg = p.sensorAvg
        ..bamAvg = p.bamAvg
        ..gravimetric = p.gravimetric
        ..sensorVsGravPct = p.sensorVsGravPct
        ..bamVsGravPct = p.bamVsGravPct;
    }
    if (json['pm25'] is Map<String, dynamic>) {
      final p = GravimetricRow.fromJson(json['pm25'] as Map<String, dynamic>);
      model.pm25
        ..sensorAvg = p.sensorAvg
        ..bamAvg = p.bamAvg
        ..gravimetric = p.gravimetric
        ..sensorVsGravPct = p.sensorVsGravPct
        ..bamVsGravPct = p.bamVsGravPct;
    }
    return model;
  }
}
