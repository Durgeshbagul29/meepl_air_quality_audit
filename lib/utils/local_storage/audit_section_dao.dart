import 'package:drift/drift.dart';

import 'package:meepl_air_quality_audit/utils/local_storage/local_database.dart';

part 'audit_section_dao.g.dart';

@DriftAccessor(tables: [AuditSections])
class AuditSectionDao extends DatabaseAccessor<LocalDatabase>
    with _$AuditSectionDaoMixin {
  AuditSectionDao(super.db);

  /// Fetches all sections (SA–SJ) for a given [auditId].
  Future<List<AuditSection>> getSectionsForAudit(String auditId) {
    return (select(auditSections)..where((t) => t.auditId.equals(auditId)))
        .get();
  }

  /// Fetches a single section by [auditId] and [sectionKey].
  Future<AuditSection?> getSection(String auditId, String sectionKey) {
    return (select(auditSections)
          ..where((t) =>
              t.auditId.equals(auditId) & t.sectionKey.equals(sectionKey)))
        .getSingleOrNull();
  }

  /// Inserts or updates a section, incrementing its local version when dirty.
  Future<int> upsertSection({
    required String auditId,
    required String sectionKey,
    required String sectionData,
    required bool isCompleted,
    required String syncStatus,
  }) async {
    final existing = await getSection(auditId, sectionKey);
    final nextVersion = (existing?.localVersion ?? 0) + 1;
    final now = DateTime.now();

    await into(auditSections).insertOnConflictUpdate(
      AuditSectionsCompanion(
        auditId: Value(auditId),
        sectionKey: Value(sectionKey),
        sectionData: Value(sectionData),
        isCompleted: Value(isCompleted),
        syncStatus: Value(syncStatus),
        localVersion: Value(nextVersion),
        syncedVersion: Value(existing?.syncedVersion ?? 0),
        updatedAt: Value(now),
        lastSyncedAt: Value(existing?.lastSyncedAt),
        serverUpdatedAt: Value(existing?.serverUpdatedAt),
      ),
    );
    return nextVersion;
  }

  /// Seeds an initial section row if it does not already exist.
  Future<void> seedSectionIfAbsent({
    required String auditId,
    required String sectionKey,
    required String sectionData,
    required bool isCompleted,
    String syncStatus = 'pending',
  }) async {
    final existing = await getSection(auditId, sectionKey);
    if (existing != null) return;
    await into(auditSections).insert(
      AuditSectionsCompanion.insert(
        auditId: auditId,
        sectionKey: sectionKey,
        sectionData: sectionData,
        isCompleted: Value(isCompleted),
        syncStatus: Value(syncStatus),
        localVersion: const Value(1),
        syncedVersion: const Value(0),
        updatedAt: DateTime.now(),
      ),
    );
  }

  /// Marks a section as synced ONLY if no newer local edits occurred during sync.
  /// Returns true if marked synced, false if a newer local version exists.
  Future<bool> markSectionSyncedIfVersionMatches({
    required String auditId,
    required String sectionKey,
    required int syncedVersion,
    DateTime? serverUpdatedAt,
  }) async {
    final current = await getSection(auditId, sectionKey);
    if (current == null) return false;

    // Conflict/concurrency guard: do not mark newer local edits as synced.
    if (current.localVersion > syncedVersion) {
      await (update(auditSections)
            ..where((t) =>
                t.auditId.equals(auditId) & t.sectionKey.equals(sectionKey)))
          .write(
        AuditSectionsCompanion(
          syncedVersion: Value(syncedVersion),
          lastSyncedAt: Value(DateTime.now()),
          serverUpdatedAt: serverUpdatedAt != null
              ? Value(serverUpdatedAt)
              : const Value.absent(),
        ),
      );
      return false;
    }

    await (update(auditSections)
          ..where((t) =>
              t.auditId.equals(auditId) & t.sectionKey.equals(sectionKey)))
        .write(
      AuditSectionsCompanion(
        syncStatus: const Value('synced'),
        syncedVersion: Value(syncedVersion),
        lastSyncedAt: Value(DateTime.now()),
        serverUpdatedAt: serverUpdatedAt != null
            ? Value(serverUpdatedAt)
            : const Value.absent(),
      ),
    );
    return true;
  }

  /// Updates section sync status (e.g. 'syncing', 'failed', 'pending').
  Future<void> updateSectionSyncStatus(
    String auditId,
    String sectionKey,
    String syncStatus,
  ) {
    return (update(auditSections)
          ..where((t) =>
              t.auditId.equals(auditId) & t.sectionKey.equals(sectionKey)))
        .write(AuditSectionsCompanion(syncStatus: Value(syncStatus)));
  }

  /// Marks all unedited initial sections (`localVersion == 1`) as synced
  /// once the parent `create_draft` call succeeds on the backend.
  Future<void> markInitialSectionsSynced(String auditId) {
    return (update(auditSections)
          ..where((t) =>
              t.auditId.equals(auditId) &
              t.localVersion.equals(1) &
              t.syncStatus.equals('pending')))
        .write(
      AuditSectionsCompanion(
        syncStatus: const Value('synced'),
        syncedVersion: const Value(1),
        lastSyncedAt: Value(DateTime.now()),
      ),
    );
  }

  /// Returns all sections for [auditId] that still need synchronization.
  Future<List<AuditSection>> getPendingSections(String auditId) {
    return (select(auditSections)
          ..where((t) =>
              t.auditId.equals(auditId) &
              t.syncStatus.isNotValue('synced')))
        .get();
  }
}
