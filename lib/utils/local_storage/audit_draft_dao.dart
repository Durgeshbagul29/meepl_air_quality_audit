import 'package:drift/drift.dart';

import 'package:meepl_air_quality_audit/utils/local_storage/local_database.dart';

part 'audit_draft_dao.g.dart';

@DriftAccessor(tables: [AuditDrafts])
class AuditDraftDao extends DatabaseAccessor<LocalDatabase>
    with _$AuditDraftDaoMixin {
  AuditDraftDao(super.db);

  /// Returns all locally stored audits ordered by most recently updated.
  Future<List<AuditDraft>> getAllDrafts() {
    return (select(auditDrafts)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .get();
  }

  /// Watches all locally stored audits for reactive UI updates.
  Stream<List<AuditDraft>> watchAllDrafts() {
    return (select(auditDrafts)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch();
  }

  /// Returns only unfinished (non-submitted) drafts.
  Future<List<AuditDraft>> getUnfinishedDrafts() {
    return (select(auditDrafts)
          ..where((t) => t.status.isNotValue('Submitted'))
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .get();
  }

  /// Fetches a single draft by [auditId].
  Future<AuditDraft?> getDraftById(String auditId) {
    return (select(auditDrafts)..where((t) => t.auditId.equals(auditId)))
        .getSingleOrNull();
  }

  /// Inserts or updates an audit draft record.
  Future<void> upsertDraft(AuditDraftsCompanion entry) {
    return into(auditDrafts).insertOnConflictUpdate(entry);
  }

  /// Updates the audit lifecycle status (e.g., Draft -> Submitted).
  Future<void> updateAuditStatus(String auditId, String status) {
    return (update(auditDrafts)..where((t) => t.auditId.equals(auditId))).write(
      AuditDraftsCompanion(
        status: Value(status),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  /// Updates the overall synchronization status of the audit.
  Future<void> updateSyncStatus(
    String auditId,
    String syncStatus, {
    String? serverId,
    DateTime? lastSyncedAt,
    DateTime? serverUpdatedAt,
    int? serverVersion,
  }) {
    return (update(auditDrafts)..where((t) => t.auditId.equals(auditId))).write(
      AuditDraftsCompanion(
        syncStatus: Value(syncStatus),
        serverId: serverId != null ? Value(serverId) : const Value.absent(),
        lastSyncedAt:
            lastSyncedAt != null ? Value(lastSyncedAt) : const Value.absent(),
        serverUpdatedAt: serverUpdatedAt != null
            ? Value(serverUpdatedAt)
            : const Value.absent(),
        serverVersion:
            serverVersion != null ? Value(serverVersion) : const Value.absent(),
      ),
    );
  }

  /// Deletes an audit draft and all its sections, queue items, and file refs.
  Future<void> deleteDraftCascade(String auditId) async {
    await transaction(() async {
      await (delete(attachedDatabase.auditSyncQueue)
            ..where((t) => t.auditId.equals(auditId)))
          .go();
      await (delete(attachedDatabase.auditFiles)
            ..where((t) => t.auditId.equals(auditId)))
          .go();
      await (delete(attachedDatabase.auditSections)
            ..where((t) => t.auditId.equals(auditId)))
          .go();
      await (delete(auditDrafts)..where((t) => t.auditId.equals(auditId))).go();
    });
  }
}
