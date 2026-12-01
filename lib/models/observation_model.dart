/// Photo attachment entry. UI-only phase: [path] stays null for placeholders.
class AttachmentModel {
  final String id;
  String label;
  String? path;
  final bool isPlaceholder;
  AttachmentModel({required this.id, required this.label, this.path, this.isPlaceholder = true});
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
}
