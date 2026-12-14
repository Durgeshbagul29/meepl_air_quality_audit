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

  Map<String, dynamic> toJson() => {
        'hour': hour,
        'timeSlot': timeSlot,
        'sensorPm10': sensorPm10,
        'bamPm10': bamPm10,
        'sensorPm25': sensorPm25,
        'bamPm25': bamPm25,
        'temperature': temperature,
        'rh': rh,
        'ws': ws,
        'wd': wd,
        'remarks': remarks,
        'invalid': invalid,
      };

  factory HourlyReadingModel.fromJson(Map<String, dynamic> json) => HourlyReadingModel(
        hour: (json['hour'] ?? 1) as int,
        timeSlot: (json['timeSlot'] ?? '') as String,
        sensorPm10: (json['sensorPm10'] ?? '') as String,
        bamPm10: (json['bamPm10'] ?? '') as String,
        sensorPm25: (json['sensorPm25'] ?? '') as String,
        bamPm25: (json['bamPm25'] ?? '') as String,
        temperature: (json['temperature'] ?? '') as String,
        rh: (json['rh'] ?? '') as String,
        ws: (json['ws'] ?? '') as String,
        wd: (json['wd'] ?? '') as String,
        remarks: (json['remarks'] ?? '') as String,
        invalid: (json['invalid'] ?? false) as bool,
      );
}
