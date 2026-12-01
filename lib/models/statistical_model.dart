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
}
