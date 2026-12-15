/// SECTION C row – Compliance Checks.
class ComplianceModel {
  final String code;
  final String text;
  final String clause;
  bool? answerYes; // null = unanswered
  String photoNo;
  String remark;

  ComplianceModel({
    required this.code,
    required this.text,
    required this.clause,
    this.answerYes,
    this.photoNo = '',
    this.remark = '',
  });

  bool get isTamperCheck => code == 'B7' || code == 'C8';
  bool get isAnswered => answerYes != null;

  /// Source rule: 'No' in B1–B6 (or legacy C1–C7) is a deficiency; 'Yes' in B7 (or legacy C8) is a deficiency.
  /// Unanswered is never a deficiency.
  bool get isDeficiency {
    if (answerYes == null) return false;
    return isTamperCheck ? answerYes == true : answerYes == false;
  }

  Map<String, dynamic> toJson() => {
        'code': code,
        'text': text,
        'clause': clause,
        'answerYes': answerYes,
        'photoNo': photoNo,
        'remark': remark,
      };

  factory ComplianceModel.fromJson(Map<String, dynamic> json) => ComplianceModel(
        code: (json['code'] ?? '') as String,
        text: (json['text'] ?? '') as String,
        clause: (json['clause'] ?? '') as String,
        answerYes: json['answerYes'] as bool?,
        photoNo: (json['photoNo'] ?? '') as String,
        remark: (json['remark'] ?? '') as String,
      );
}
