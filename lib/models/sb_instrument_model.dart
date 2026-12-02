/// SECTION B row – Reference Instruments Used.
class InstrumentModel {
  final String instrument;
  String makeModel;
  String serialNo;
  DateTime? lastCalibration;

  InstrumentModel({required this.instrument, this.makeModel = '', this.serialNo = '', this.lastCalibration});

  bool get isFilled => makeModel.trim().isNotEmpty && serialNo.trim().isNotEmpty && lastCalibration != null;

  Map<String, dynamic> toJson() => {
        'instrument': instrument,
        'makeModel': makeModel,
        'serialNo': serialNo,
        'lastCalibration': lastCalibration?.toIso8601String(),
      };

  factory InstrumentModel.fromJson(Map<String, dynamic> json) => InstrumentModel(
        instrument: (json['instrument'] ?? '') as String,
        makeModel: (json['makeModel'] ?? '') as String,
        serialNo: (json['serialNo'] ?? '') as String,
        lastCalibration: json['lastCalibration'] == null
            ? null
            : DateTime.tryParse(json['lastCalibration'] as String),
      );
}
