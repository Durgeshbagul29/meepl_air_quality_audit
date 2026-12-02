/// SECTION J row – one sign-off role. The signature is a PNG file on disk;
/// only its file path is stored here.
class SignoffModel {
  final String role;
  String name;
  String? signatureImagePath;
  DateTime? signedDate;
  String signedTime; // HH:mm
  bool isSigned;

  SignoffModel({
    required this.role,
    this.name = '',
    this.signatureImagePath,
    this.signedDate,
    this.signedTime = '',
    this.isSigned = false,
  });

  Map<String, dynamic> toMap() => {
        'role': role,
        'name': name,
        'signatureImagePath': signatureImagePath,
        'signedDate': signedDate?.toIso8601String(),
        'signedTime': signedTime,
        'isSigned': isSigned,
      };

  Map<String, dynamic> toJson() => toMap();

  factory SignoffModel.fromJson(Map<String, dynamic> json) =>
      SignoffModel.fromMap(json);

  factory SignoffModel.fromMap(Map<String, dynamic> m) => SignoffModel(
        role: (m['role'] ?? '') as String,
        name: (m['name'] ?? '') as String,
        signatureImagePath: m['signatureImagePath'] as String?,
        signedDate: m['signedDate'] == null ? null : DateTime.tryParse(m['signedDate'] as String),
        signedTime: (m['signedTime'] ?? '') as String,
        isSigned: (m['isSigned'] ?? false) as bool,
      );
}
