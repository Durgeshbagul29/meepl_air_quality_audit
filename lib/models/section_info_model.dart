/// Metadata describing one section (A–J) of the Format D-01 datasheet.
class SectionInfo {
  final String letter;
  final String title;
  final String description;

  const SectionInfo(this.letter, this.title, this.description);

  String get label => 'SECTION $letter';
  String get full => 'Section $letter – $title';
}
