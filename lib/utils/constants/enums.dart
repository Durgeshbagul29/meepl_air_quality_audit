enum AuditSyncStatus { draft, inProgress, completed, submitted }

enum ConnectivityState { connected, offline }

enum AppColorTheme {
  blue('E-Com Blue'),
  green('MEEPL Green');

  const AppColorTheme(this.label);
  final String label;
}

enum AppFontOption {
  roboto('Roboto', 'Roboto'),
  nunito('Nunito', 'Nunito');

  const AppFontOption(this.label, this.fontFamily);
  final String label;
  final String fontFamily;
}
