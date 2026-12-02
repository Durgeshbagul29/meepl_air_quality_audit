import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';

/// Audit lifecycle status (separate from synchronization status).
enum AuditLifecycleStatus {
  draft('draft', AppConstants.stDraft),
  inProgress('in_progress', AppConstants.stInProgress),
  completed('completed', AppConstants.stCompleted),
  submitted('submitted', AppConstants.stSubmitted),
  approved('approved', 'Approved'),
  rejected('rejected', 'Rejected');

  const AuditLifecycleStatus(this.apiKey, this.label);
  final String apiKey;
  final String label;

  static AuditLifecycleStatus fromString(String? value) {
    final normalized = (value ?? '').trim().toLowerCase();
    for (final status in values) {
      if (status.apiKey == normalized || status.label.toLowerCase() == normalized) {
        return status;
      }
    }
    return AuditLifecycleStatus.draft;
  }
}

/// Synchronization status between local SQLite and the backend.
enum SyncStatus {
  pending('pending', 'Saved Locally'),
  syncing('syncing', 'Syncing'),
  synced('synced', 'Synced'),
  failed('failed', 'Sync Failed');

  const SyncStatus(this.key, this.displayLabel);
  final String key;
  final String displayLabel;

  static SyncStatus fromString(String? value) {
    final normalized = (value ?? '').trim().toLowerCase();
    for (final status in values) {
      if (status.key == normalized) return status;
    }
    return SyncStatus.pending;
  }
}

/// Canonical section identifiers SA–SJ mapped to 0-based form indices.
class AuditSectionKeys {
  AuditSectionKeys._();

  static const String sa = 'SA';
  static const String sb = 'SB';
  static const String sc = 'SC';
  static const String sd = 'SD';
  static const String se = 'SE';
  static const String sf = 'SF';
  static const String sg = 'SG';
  static const String sh = 'SH';
  static const String si = 'SI';
  static const String sj = 'SJ';

  static const List<String> all = [sa, sb, sc, sd, se, sf, sg, sh, si, sj];

  static String fromIndex(int index) {
    if (index < 0 || index >= all.length) {
      throw RangeError.index(index, all, 'index');
    }
    return all[index];
  }

  static int toIndex(String sectionKey) => all.indexOf(sectionKey);
}
