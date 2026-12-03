enum AuditSyncStatus { draft, inProgress, completed, submitted }

enum ConnectivityState { connected, offline }

enum AppColorTheme {
  blue('Sky Blue'),
  green('MEEPL Green');

  const AppColorTheme(this.label);
  final String label;
}

enum AppFontOption {
  roboto('Roboto', 'Roboto'),
  nunito('Nunito', 'Nunito'),
  ptSans('PT Sans', 'PTSans');

  const AppFontOption(this.label, this.fontFamily);
  final String label;
  final String fontFamily;
}
