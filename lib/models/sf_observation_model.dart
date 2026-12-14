/// Photo attachment entry. UI-only phase: [path] stays null for placeholders.
class AttachmentModel {
  final String id;
  String label;
  String? path;
  final bool isPlaceholder;
  AttachmentModel({required this.id, required this.label, this.path, this.isPlaceholder = true});

  Map<String, dynamic> toJson() => {
        'id': id,
        'label': label,
        'path': path,
        'isPlaceholder': isPlaceholder,
      };

  factory AttachmentModel.fromJson(Map<String, dynamic> json) => AttachmentModel(
        id: (json['id'] ?? '') as String,
        label: (json['label'] ?? '') as String,
        path: json['path'] as String?,
        isPlaceholder: (json['isPlaceholder'] ?? true) as bool,
      );
}

/// SECTION H data – Site Observations.
class ObservationModel {
  String activities;
  final Set<String> dustControls;
  String interruptions;
  String photoNumbers;
  String rawDataFile;
  String other;
  final List<AttachmentModel> attachments;

  ObservationModel({
    this.activities = '',
    Set<String>? dustControls,
    this.interruptions = '',
    this.photoNumbers = '',
    this.rawDataFile = '',
    this.other = '',
    List<AttachmentModel>? attachments,
  })  : dustControls = dustControls ?? <String>{},
        attachments = attachments ?? <AttachmentModel>[];

  Map<String, dynamic> toJson() => {
        'activities': activities,
        'dustControls': dustControls.toList(),
        'interruptions': interruptions,
        'photoNumbers': photoNumbers,
        'rawDataFile': rawDataFile,
        'other': other,
        'attachments': attachments.map((a) => a.toJson()).toList(),
      };

  factory ObservationModel.fromJson(Map<String, dynamic> json) => ObservationModel(
        activities: (json['activities'] ?? '') as String,
        dustControls: (json['dustControls'] as List<dynamic>? ?? const [])
            .map((e) => e.toString())
            .toSet(),
        interruptions: (json['interruptions'] ?? '') as String,
        photoNumbers: (json['photoNumbers'] ?? '') as String,
        rawDataFile: (json['rawDataFile'] ?? '') as String,
        other: (json['other'] ?? '') as String,
        attachments: (json['attachments'] as List<dynamic>? ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(AttachmentModel.fromJson)
            .toList(),
      );
}
