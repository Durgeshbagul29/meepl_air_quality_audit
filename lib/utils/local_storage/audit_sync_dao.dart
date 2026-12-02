import 'package:drift/drift.dart';

import 'package:meepl_air_quality_audit/utils/local_storage/local_database.dart';

part 'audit_sync_dao.g.dart';

@DriftAccessor(tables: [AuditSyncQueue, AuditFiles])
class AuditSyncDao extends DatabaseAccessor<LocalDatabase>
    with _$AuditSyncDaoMixin {
  AuditSyncDao(super.db);

  // ---- Sync Queue ----------------------------------------------------------

  /// Enqueues or updates a pending sync operation for an audit/section.
  Future<void> enqueueOperation({
    required String auditId,
    String? sectionKey,
    required String operation,
    required String idempotencyKey,
    int targetVersion = 1,
    String? payload,
  }) async {
    final now = DateTime.now();
    // Deduplicate pending/failed operations for the same audit + section + op.
    final existing = await (select(auditSyncQueue)
          ..where((t) {
            Expression<bool> cond = t.auditId.equals(auditId) &
                t.operation.equals(operation) &
                t.status.isIn(['pending', 'failed']);
            if (sectionKey != null) {
              cond = cond & t.sectionKey.equals(sectionKey);
            } else {
              cond = cond & t.sectionKey.isNull();
            }
            return cond;
          }))
        .getSingleOrNull();

    if (existing != null) {
      await (update(auditSyncQueue)..where((t) => t.id.equals(existing.id)))
          .write(
        AuditSyncQueueCompanion(
          targetVersion: Value(targetVersion),
          payload: Value(payload),
          status: const Value('pending'),
          updatedAt: Value(now),
        ),
      );
      return;
    }

    await into(auditSyncQueue).insert(
      AuditSyncQueueCompanion.insert(
        auditId: auditId,
        sectionKey: Value(sectionKey),
        operation: operation,
        idempotencyKey: idempotencyKey,
        targetVersion: Value(targetVersion),
        payload: Value(payload),
        status: const Value('pending'),
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  /// Returns all pending or failed sync queue items ordered FIFO.
  Future<List<AuditSyncQueueData>> getPendingQueue({String? auditId}) {
    final query = select(auditSyncQueue)
      ..where((t) {
        final base = t.status.isIn(['pending', 'failed']);
        return auditId != null ? base & t.auditId.equals(auditId) : base;
      })
      ..orderBy([(t) => OrderingTerm.asc(t.id)]);
    return query.get();
  }

  Future<void> markQueueItemSyncing(int id) {
    return (update(auditSyncQueue)..where((t) => t.id.equals(id))).write(
      AuditSyncQueueCompanion(
        status: const Value('syncing'),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> markQueueItemSynced(int id) {
    return (update(auditSyncQueue)..where((t) => t.id.equals(id))).write(
      AuditSyncQueueCompanion(
        status: const Value('synced'),
        lastError: const Value(null),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> markQueueItemFailed(int id, String error) async {
    final item = await (select(auditSyncQueue)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    await (update(auditSyncQueue)..where((t) => t.id.equals(id))).write(
      AuditSyncQueueCompanion(
        status: const Value('failed'),
        retryCount: Value((item?.retryCount ?? 0) + 1),
        lastError: Value(error),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> resetStuckSyncingItems() {
    return (update(auditSyncQueue)..where((t) => t.status.equals('syncing')))
        .write(
      AuditSyncQueueCompanion(
        status: const Value('pending'),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<int> countPendingItems() async {
    final rows = await getPendingQueue();
    return rows.length;
  }

  // ---- File Upload Tracking ------------------------------------------------

  /// Registers or updates a local file (signature PNG or attachment) for upload.
  Future<void> upsertAuditFile({
    required String auditId,
    required String sectionKey,
    required String roleOrKey,
    required String localPath,
  }) async {
    final now = DateTime.now();
    final existing = await (select(auditFiles)
          ..where((t) =>
              t.auditId.equals(auditId) &
              t.sectionKey.equals(sectionKey) &
              t.roleOrKey.equals(roleOrKey)))
        .getSingleOrNull();

    if (existing != null) {
      final pathChanged = existing.localPath != localPath;
      await (update(auditFiles)..where((t) => t.id.equals(existing.id))).write(
        AuditFilesCompanion(
          localPath: Value(localPath),
          uploadStatus: pathChanged
              ? const Value('pending')
              : Value(existing.uploadStatus),
          remoteUrl: pathChanged
              ? const Value(null)
              : Value(existing.remoteUrl),
          updatedAt: Value(now),
        ),
      );
      return;
    }

    await into(auditFiles).insert(
      AuditFilesCompanion.insert(
        auditId: auditId,
        sectionKey: sectionKey,
        roleOrKey: roleOrKey,
        localPath: localPath,
        uploadStatus: const Value('pending'),
        updatedAt: now,
      ),
    );
  }

  Future<List<AuditFile>> getFilesForAudit(String auditId) {
    return (select(auditFiles)..where((t) => t.auditId.equals(auditId))).get();
  }

  Future<List<AuditFile>> getPendingFilesForAudit(String auditId) {
    return (select(auditFiles)
          ..where((t) =>
              t.auditId.equals(auditId) &
              t.uploadStatus.isNotValue('uploaded')))
        .get();
  }

  Future<void> markFileUploaded(int fileId, {String? remoteUrl}) {
    return (update(auditFiles)..where((t) => t.id.equals(fileId))).write(
      AuditFilesCompanion(
        uploadStatus: const Value('uploaded'),
        remoteUrl: remoteUrl != null ? Value(remoteUrl) : const Value.absent(),
        uploadedAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> markFileFailed(int fileId) {
    return (update(auditFiles)..where((t) => t.id.equals(fileId))).write(
      AuditFilesCompanion(
        uploadStatus: const Value('failed'),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> deleteFileRecord(String auditId, String sectionKey, String roleOrKey) {
    return (delete(auditFiles)
          ..where((t) =>
              t.auditId.equals(auditId) &
              t.sectionKey.equals(sectionKey) &
              t.roleOrKey.equals(roleOrKey)))
        .go();
  }
}
