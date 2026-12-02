/// SECTION D row – Hourly comparison. Values kept as entered text.
class HourlyReadingModel {
  final int hour;
  String timeSlot;
  String sensorPm10;
  String bamPm10;
  String sensorPm25;
  String bamPm25;
  String temperature;
  String rh;
  String ws;
  String wd;
  String remarks;
  bool invalid; // marked 'INV'

  HourlyReadingModel({
    required this.hour,
    this.timeSlot = '',
    this.sensorPm10 = '',
    this.bamPm10 = '',
    this.sensorPm25 = '',
    this.bamPm25 = '',
    this.temperature = '',
    this.rh = '',
    this.ws = '',
    this.wd = '',
    this.remarks = '',
    this.invalid = false,
  });
}
