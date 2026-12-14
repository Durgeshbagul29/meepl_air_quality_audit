/// SECTION F data – Statistical Summary (paired hourly values).
/// All values are entered manually by the engineer.
class StatisticalModel {
  String nPm10;
  String nPm25;
  String r2Pm10;
  String r2Pm25;
  String biasPm10;
  String biasPm25;
  String rmsePm10;
  String rmsePm25;

  StatisticalModel({
    this.nPm10 = '',
    this.nPm25 = '',
    this.r2Pm10 = '',
    this.r2Pm25 = '',
    this.biasPm10 = '',
    this.biasPm25 = '',
    this.rmsePm10 = '',
    this.rmsePm25 = '',
  });

  Map<String, dynamic> toJson() => {
        'nPm10': nPm10,
        'nPm25': nPm25,
        'r2Pm10': r2Pm10,
        'r2Pm25': r2Pm25,
        'biasPm10': biasPm10,
        'biasPm25': biasPm25,
        'rmsePm10': rmsePm10,
        'rmsePm25': rmsePm25,
      };

  factory StatisticalModel.fromJson(Map<String, dynamic> json) => StatisticalModel(
        nPm10: (json['nPm10'] ?? '') as String,
        nPm25: (json['nPm25'] ?? '') as String,
        r2Pm10: (json['r2Pm10'] ?? '') as String,
        r2Pm25: (json['r2Pm25'] ?? '') as String,
        biasPm10: (json['biasPm10'] ?? '') as String,
        biasPm25: (json['biasPm25'] ?? '') as String,
        rmsePm10: (json['rmsePm10'] ?? '') as String,
        rmsePm25: (json['rmsePm25'] ?? '') as String,
      );
}
