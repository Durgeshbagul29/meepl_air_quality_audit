/// SECTION B row – Reference Instruments Used.
class InstrumentModel {
  final String instrument;
  String makeModel;
  String serialNo;
  DateTime? lastCalibration;

  InstrumentModel({required this.instrument, this.makeModel = '', this.serialNo = '', this.lastCalibration});

  bool get isFilled => makeModel.trim().isNotEmpty && serialNo.trim().isNotEmpty && lastCalibration != null;
}
