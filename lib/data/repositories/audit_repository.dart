import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import 'package:meepl_air_quality_audit/data/mock_data.dart';
import 'package:meepl_air_quality_audit/data/services/api/api_client.dart';
import 'package:meepl_air_quality_audit/data/services/api/audit_api_service.dart';
import 'package:meepl_air_quality_audit/data/services/local_file_service.dart';
import 'package:meepl_air_quality_audit/data/services/validation_service.dart';
import 'package:meepl_air_quality_audit/models/audit_model.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/constants/audit_status.dart';
import 'package:meepl_air_quality_audit/utils/local_storage/audit_draft_dao.dart';
import 'package:meepl_air_quality_audit/utils/local_storage/audit_section_dao.dart';
import 'package:meepl_air_quality_audit/utils/local_storage/audit_sync_dao.dart';
import 'package:meepl_air_quality_audit/utils/local_storage/local_database.dart';

/// Result of a final audit submission attempt.
class SubmissionResult {
  final bool success;
  final bool isOffline;
  final bool isConflict;
  final String message;

  const SubmissionResult._({
    required this.success,
    this.isOffline = false,
    this.isConflict = false,
    required this.message,
  });

  factory SubmissionResult.ok([String message = 'Audit submitted successfully.']) =>
      SubmissionResult._(success: true, message: message);

  factory SubmissionResult.offline([
    String message =
        'Internet connection is required for final submission. Your audit is safely saved locally and can be submitted when online.',
  ]) =>
      SubmissionResult._(success: false, isOffline: true, message: message);

  factory SubmissionResult.failure(String message, {bool isConflict = false}) =>
      SubmissionResult._(
        success: false,
        isConflict: isConflict,
        message: message,
      );
}

/// Summary of a synchronization run.
class SyncRunSummary {
  final int syncedCount;
  final int failedCount;
  final int skippedCount;
  final String? lastError;

  const SyncRunSummary({
    this.syncedCount = 0,
    this.failedCount = 0,
    this.skippedCount = 0,
    this.lastError,
  });
}

/// Coordinates local SQLite (Drift), local signature/attachment files,
/// and remote Dio API synchronization with conflict protection.
class AuditRepository {
  AuditRepository({
    required LocalDatabase database,
    required AuditApiService apiService,
    required LocalFileService fileService,
    required ValidationService validationService,
    Uuid? uuid,
  })  : _db = database,
        _api = apiService,
        _files = fileService,
        _validation = validationService,
        _uuid = uuid ?? const Uuid();

  final LocalDatabase _db;
  final AuditApiService _api;
  final LocalFileService _files;
  final ValidationService _validation;
  final Uuid _uuid;
  bool _samplesSeededForDb = false;

  AuditDraftDao get _draftDao => _db.auditDraftDao;
  AuditSectionDao get _sectionDao => _db.auditSectionDao;
  AuditSyncDao get _syncDao => _db.auditSyncDao;

  bool _isGlobalSyncRunning = false;
  final Set<String> _inFlightAudits = <String>{};
  final Set<String> _inFlightSubmissions = <String>{};

  // ---- Startup & Restoration -----------------------------------------------

  /// Initializes local storage, resets any interrupted sync jobs,
  /// optionally seeds demo records on first launch, and restores all audits.
  Future<List<AuditModel>> loadAllAudits({bool seedDemoIfEmpty = true}) async {
    await _syncDao.resetStuckSyncingItems();

    var drafts = await _draftDao.getAllDrafts();
    if (drafts.isEmpty && seedDemoIfEmpty) {
      final seeded = await _seedDemoSamplesOnce();
      if (seeded.isNotEmpty) return seeded;
      drafts = await _draftDao.getAllDrafts();
    }

    final result = <AuditModel>[];
    for (final draft in drafts) {
      final sections = await _sectionDao.getSectionsForAudit(draft.auditId);
      result.add(_reconstructAudit(draft, sections));
    }
    return result;
  }

  /// Restores unfinished (non-submitted) drafts from SQLite.
  Future<List<AuditModel>> loadUnfinishedDrafts() async {
    final drafts = await _draftDao.getUnfinishedDrafts();
    final result = <AuditModel>[];
    for (final draft in drafts) {
      final sections = await _sectionDao.getSectionsForAudit(draft.auditId);
      result.add(_reconstructAudit(draft, sections));
    }
    return result;
  }

  /// Loads a single audit and all its sections from SQLite.
  Future<AuditModel?> loadAuditById(String auditId) async {
    final draft = await _draftDao.getDraftById(auditId);
    if (draft == null) return null;
    final sections = await _sectionDao.getSectionsForAudit(auditId);
    return _reconstructAudit(draft, sections);
  }

  Future<Map<String, String>> loadSectionSyncStatuses(String auditId) async {
    final sections = await _sectionDao.getSectionsForAudit(auditId);
    return {for (final s in sections) s.sectionKey: s.syncStatus};
  }

  Future<int> pendingSyncCount() => _syncDao.countPendingItems();

  Future<List<AuditModel>> _seedDemoSamplesOnce() async {
    if (_samplesSeededForDb) return const <AuditModel>[];
    _samplesSeededForDb = true;

    final samples = MockData.sampleAudits();
    await _db.batch((batch) {
      for (final audit in samples) {
        final completed = _validation.completedSections(audit);
        final percent = _validation.percent(audit);
        batch.insert(
          _db.auditDrafts,
          AuditDraftsCompanion.insert(
            auditId: audit.id,
            serverId: Value(audit.serverId),
            siteId: Value(audit.site.siteId),
            projectName: Value(audit.site.projectName),
            auditType: Value(audit.site.auditType),
            ward: Value(audit.site.ward),
            status: Value(audit.status),
            syncStatus: Value(SyncStatus.synced.key),
            isSample: Value(audit.isSample),
            saveCount: Value(audit.saveCount),
            localVersion: Value(audit.version),
            completedSections: Value(completed),
            progressPercent: Value(percent),
            createdAt: audit.createdAt,
            updatedAt: audit.updatedAt,
            lastSyncedAt: Value(audit.lastSyncedAt),
          ),
          mode: InsertMode.insertOrIgnore,
        );
        for (var i = 0; i < AuditSectionKeys.all.length; i++) {
          final key = AuditSectionKeys.all[i];
          batch.insert(
            _db.auditSections,
            AuditSectionsCompanion.insert(
              auditId: audit.id,
              sectionKey: key,
              sectionData: jsonEncode(audit.sectionToJson(key)),
              isCompleted: Value(_validation.isComplete(audit, i)),
              syncStatus: Value(SyncStatus.synced.key),
              localVersion: const Value(1),
              syncedVersion: const Value(1),
              updatedAt: audit.updatedAt,
              lastSyncedAt: Value(audit.updatedAt),
            ),
            mode: InsertMode.insertOrIgnore,
          );
        }
      }
    });
    return samples;
  }

  // ---- Draft Creation & Section-Wise Saving --------------------------------

  /// Builds a new local-first draft audit model with a unique ID.
  AuditModel buildNewDraft() {
    final auditId =
        'AUD-${_uuid.v4().substring(0, 8).toUpperCase()}-${DateTime.now().millisecondsSinceEpoch % 10000}';
    return AuditModel(
      id: auditId,
      status: AppConstants.stDraft,
      syncStatus: SyncStatus.pending.key,
    );
  }

  /// Persists a newly created [audit] draft and all SA–SJ sections in SQLite.
  Future<void> persistNewDraft(AuditModel audit) async {
    await _persistFullAuditLocally(
      audit,
      enqueueSync: true,
      initialSyncStatus: SyncStatus.pending.key,
    );
  }

  /// Creates a new local-first draft audit in SQLite with all SA–SJ initialized.
  Future<AuditModel> createNewDraft() async {
    final audit = buildNewDraft();
    await persistNewDraft(audit);
    return audit;
  }

  Future<void> _persistFullAuditLocally(
    AuditModel audit, {
    required bool enqueueSync,
    required String initialSyncStatus,
  }) async {
    final completed = _validation.completedSections(audit);
    final percent = _validation.percent(audit);

    await _db.transaction(() async {
      await _draftDao.upsertDraft(
        AuditDraftsCompanion(
          auditId: Value(audit.id),
          serverId: Value(audit.serverId),
          siteId: Value(audit.site.siteId),
          projectName: Value(audit.site.projectName),
          auditType: Value(audit.site.auditType),
          ward: Value(audit.site.ward),
          status: Value(audit.status),
          syncStatus: Value(initialSyncStatus),
          isSample: Value(audit.isSample),
          saveCount: Value(audit.saveCount),
          localVersion: Value(audit.version),
          completedSections: Value(completed),
          progressPercent: Value(percent),
          createdAt: Value(audit.createdAt),
          updatedAt: Value(audit.updatedAt),
          lastSyncedAt: Value(audit.lastSyncedAt),
        ),
      );

      for (var i = 0; i < AuditSectionKeys.all.length; i++) {
        final key = AuditSectionKeys.all[i];
        await _sectionDao.seedSectionIfAbsent(
          auditId: audit.id,
          sectionKey: key,
          sectionData: jsonEncode(audit.sectionToJson(key)),
          isCompleted: _validation.isComplete(audit, i),
          syncStatus: initialSyncStatus,
        );
      }

      if (enqueueSync) {
        await _syncDao.enqueueOperation(
          auditId: audit.id,
          operation: 'create_draft',
          idempotencyKey: 'create_${audit.id}',
          targetVersion: audit.version,
          payload: jsonEncode(<String, dynamic>{
            'auditId': audit.id,
            'status': AuditLifecycleStatus.fromString(audit.status).apiKey,
            'createdAt': audit.createdAt.toIso8601String(),
          }),
        );
      }
    });
  }

  /// Persists a single section (`SA`–`SJ`) locally in SQLite and queues sync.
  Future<void> saveSection(
    AuditModel audit,
    int sectionIndex, {
    bool enqueueSync = true,
  }) async {
    final sectionKey = AuditSectionKeys.fromIndex(sectionIndex);
    final isCompleted = _validation.isComplete(audit, sectionIndex);
    final completedCount = _validation.completedSections(audit);
    final percent = _validation.percent(audit);
    final now = DateTime.now();

    audit.updatedAt = now;
    audit.version++;
    if (audit.status != AppConstants.stSubmitted) {
      audit.syncStatus = SyncStatus.pending.key;
    }

    final encoded = jsonEncode(audit.sectionToJson(sectionKey));

    final nextVersion = await _sectionDao.upsertSection(
      auditId: audit.id,
      sectionKey: sectionKey,
      sectionData: encoded,
      isCompleted: isCompleted,
      syncStatus: SyncStatus.pending.key,
    );

    await _draftDao.upsertDraft(
      AuditDraftsCompanion(
        auditId: Value(audit.id),
        serverId: Value(audit.serverId),
        siteId: Value(audit.site.siteId),
        projectName: Value(audit.site.projectName),
        auditType: Value(audit.site.auditType),
        ward: Value(audit.site.ward),
        status: Value(audit.status),
        syncStatus: Value(SyncStatus.pending.key),
        isSample: Value(audit.isSample),
        saveCount: Value(audit.saveCount),
        localVersion: Value(audit.version),
        completedSections: Value(completedCount),
        progressPercent: Value(percent),
        createdAt: Value(audit.createdAt),
        updatedAt: Value(now),
        lastSyncedAt: Value(audit.lastSyncedAt),
      ),
    );

    if (sectionKey == AuditSectionKeys.sj) {
      await _syncSignatureFileRecords(audit);
    } else if (sectionKey == AuditSectionKeys.sh) {
      await _syncAttachmentFileRecords(audit);
    }

    if (enqueueSync) {
      await _syncDao.enqueueOperation(
        auditId: audit.id,
        sectionKey: sectionKey,
        operation: 'upsert_section',
        idempotencyKey: 'sec_${audit.id}_${sectionKey}_v$nextVersion',
        targetVersion: nextVersion,
      );
    }
  }

  /// Saves all 10 sections (`SA`–`SJ`) locally in SQLite.
  Future<void> saveAllSections(
    AuditModel audit, {
    bool enqueueSync = true,
  }) async {
    for (var i = 0; i < AuditSectionKeys.all.length; i++) {
      await saveSection(audit, i, enqueueSync: enqueueSync);
    }
  }

  Future<void> _syncSignatureFileRecords(AuditModel audit) async {
    for (var i = 0; i < audit.signoffs.length; i++) {
      final roleKey = 'role${i + 1}';
      final path = audit.signoffs[i].signatureImagePath;
      if (path != null && path.isNotEmpty) {
        await _syncDao.upsertAuditFile(
          auditId: audit.id,
          sectionKey: AuditSectionKeys.sj,
          roleOrKey: roleKey,
          localPath: path,
        );
      } else {
        await _syncDao.deleteFileRecord(
          audit.id,
          AuditSectionKeys.sj,
          roleKey,
        );
      }
    }
  }

  Future<void> _syncAttachmentFileRecords(AuditModel audit) async {
    for (final att in audit.observation.attachments) {
      if (!att.isPlaceholder && att.path != null && att.path!.isNotEmpty) {
        await _syncDao.upsertAuditFile(
          auditId: audit.id,
          sectionKey: AuditSectionKeys.sh,
          roleOrKey: att.id,
          localPath: att.path!,
        );
      }
    }
  }

  /// Deletes a draft audit, its sections, sync queue items, and local signature files.
  Future<void> deleteDraft(AuditModel audit) async {
    for (final s in audit.signoffs) {
      await _files.deleteIfExists(s.signatureImagePath);
    }
    for (final att in audit.observation.attachments) {
      if (!att.isPlaceholder) {
        await _files.deleteIfExists(att.path);
      }
    }
    await _draftDao.deleteDraftCascade(audit.id);
  }

  // ---- Synchronization Engine ----------------------------------------------

  /// Synchronizes all pending drafts and sections across the queue.
  /// Guarded by a global lock so duplicate workers never run concurrently.
  Future<SyncRunSummary> syncAllPending({required bool isOnline}) async {
    if (!isOnline || !_api.isConfigured) {
      return const SyncRunSummary();
    }
    if (_isGlobalSyncRunning) {
      return const SyncRunSummary();
    }

    _isGlobalSyncRunning = true;
    var synced = 0;
    var failed = 0;
    var skipped = 0;
    String? lastError;

    try {
      final pendingItems = await _syncDao.getPendingQueue();
      final auditIds = pendingItems.map((e) => e.auditId).toSet().toList();

      for (final auditId in auditIds) {
        final res = await syncAudit(auditId, isOnline: isOnline);
        synced += res.syncedCount;
        failed += res.failedCount;
        skipped += res.skippedCount;
        if (res.lastError != null) lastError = res.lastError;
      }
    } finally {
      _isGlobalSyncRunning = false;
    }

    return SyncRunSummary(
      syncedCount: synced,
      failedCount: failed,
      skippedCount: skipped,
      lastError: lastError,
    );
  }

  /// Synchronizes pending operations and files for a single [auditId].
  /// Ensures only one synchronization operation runs for [auditId] at a time.
  Future<SyncRunSummary> syncAudit(
    String auditId, {
    required bool isOnline,
  }) async {
    if (!isOnline || !_api.isConfigured) {
      return const SyncRunSummary();
    }
    if (_inFlightAudits.contains(auditId)) {
      return const SyncRunSummary();
    }

    _inFlightAudits.add(auditId);
    var synced = 0;
    var failed = 0;
    var skipped = 0;
    String? lastError;

    try {
      final queue = await _syncDao.getPendingQueue(auditId: auditId);
      if (queue.isEmpty) {
        final fileOk = await _uploadPendingFiles(auditId);
        await _refreshOverallSyncStatus(auditId);
        return SyncRunSummary(failedCount: fileOk ? 0 : 1);
      }

      await _draftDao.updateSyncStatus(auditId, SyncStatus.syncing.key);

      for (final item in queue) {
        await _syncDao.markQueueItemSyncing(item.id);
        try {
          if (item.operation == 'create_draft') {
            final payload = item.payload != null
                ? jsonDecode(item.payload!) as Map<String, dynamic>
                : <String, dynamic>{'auditId': auditId};
            final res = await _api.createDraft(
              auditId: auditId,
              idempotencyKey: item.idempotencyKey,
              metadata: payload,
            );
            await _sectionDao.markInitialSectionsSynced(auditId);
            await _syncDao.markQueueItemSynced(item.id);
            if (res.serverId != null) {
              await _draftDao.updateSyncStatus(
                auditId,
                SyncStatus.syncing.key,
                serverId: res.serverId,
                serverVersion: res.serverVersion,
                serverUpdatedAt: res.serverUpdatedAt,
              );
            }
            synced++;
          } else if (item.operation == 'upsert_section' &&
              item.sectionKey != null) {
            final sectionKey = item.sectionKey!;
            final section = await _sectionDao.getSection(auditId, sectionKey);
            if (section == null) {
              await _syncDao.markQueueItemSynced(item.id);
              skipped++;
              continue;
            }

            final versionBeingSynced = section.localVersion;
            await _sectionDao.updateSectionSyncStatus(
              auditId,
              sectionKey,
              SyncStatus.syncing.key,
            );

            final dataMap =
                jsonDecode(section.sectionData) as Map<String, dynamic>;
            final res = await _api.upsertSection(
              auditId: auditId,
              sectionKey: sectionKey,
              sectionData: dataMap,
              localVersion: versionBeingSynced,
              idempotencyKey:
                  'sec_${auditId}_${sectionKey}_v$versionBeingSynced',
              lastSyncedAt: section.lastSyncedAt,
            );

            final fullySynced =
                await _sectionDao.markSectionSyncedIfVersionMatches(
              auditId: auditId,
              sectionKey: sectionKey,
              syncedVersion: versionBeingSynced,
              serverUpdatedAt: res.serverUpdatedAt,
            );

            await _syncDao.markQueueItemSynced(item.id);

            if (!fullySynced) {
              // Newer local edits occurred while sync was in flight:
              // re-queue the latest version instead of marking synced!
              final latest = await _sectionDao.getSection(auditId, sectionKey);
              if (latest != null) {
                await _syncDao.enqueueOperation(
                  auditId: auditId,
                  sectionKey: sectionKey,
                  operation: 'upsert_section',
                  idempotencyKey:
                      'sec_${auditId}_${sectionKey}_v${latest.localVersion}',
                  targetVersion: latest.localVersion,
                );
              }
            }
            synced++;
          } else {
            await _syncDao.markQueueItemSynced(item.id);
            skipped++;
          }
        } on ApiException catch (e) {
          lastError = e.message;
          failed++;
          await _syncDao.markQueueItemFailed(item.id, e.message);
          if (item.sectionKey != null) {
            await _sectionDao.updateSectionSyncStatus(
              auditId,
              item.sectionKey!,
              e.isConflict ? SyncStatus.failed.key : SyncStatus.pending.key,
            );
          }
        } catch (e) {
          lastError = e.toString();
          failed++;
          await _syncDao.markQueueItemFailed(item.id, lastError);
          if (item.sectionKey != null) {
            await _sectionDao.updateSectionSyncStatus(
              auditId,
              item.sectionKey!,
              SyncStatus.pending.key,
            );
          }
        }
      }

      final filesOk = await _uploadPendingFiles(auditId);
      if (!filesOk) failed++;

      await _refreshOverallSyncStatus(auditId);
    } finally {
      _inFlightAudits.remove(auditId);
    }

    return SyncRunSummary(
      syncedCount: synced,
      failedCount: failed,
      skippedCount: skipped,
      lastError: lastError,
    );
  }

  Future<bool> _uploadPendingFiles(String auditId) async {
    final pendingFiles = await _syncDao.getPendingFilesForAudit(auditId);
    var allSucceeded = true;

    for (final f in pendingFiles) {
      if (!_files.existsSync(f.localPath)) {
        await _syncDao.markFileFailed(f.id);
        allSucceeded = false;
        continue;
      }
      try {
        final res = await _api.uploadFile(
          auditId: auditId,
          sectionKey: f.sectionKey,
          roleOrKey: f.roleOrKey,
          filePath: f.localPath,
          idempotencyKey: 'file_${auditId}_${f.sectionKey}_${f.roleOrKey}_${f.id}',
        );
        await _syncDao.markFileUploaded(f.id, remoteUrl: res.remoteUrl);
      } catch (_) {
        await _syncDao.markFileFailed(f.id);
        allSucceeded = false;
      }
    }
    return allSucceeded;
  }

  Future<void> _refreshOverallSyncStatus(String auditId) async {
    final sections = await _sectionDao.getSectionsForAudit(auditId);
    final files = await _syncDao.getFilesForAudit(auditId);
    final queue = await _syncDao.getPendingQueue(auditId: auditId);

    final hasFailed = sections.any((s) => s.syncStatus == SyncStatus.failed.key) ||
        files.any((f) => f.uploadStatus == 'failed') ||
        queue.any((q) => q.status == 'failed');
    final hasPending =
        sections.any((s) => s.syncStatus != SyncStatus.synced.key) ||
            files.any((f) => f.uploadStatus != 'uploaded') ||
            queue.isNotEmpty;

    if (hasFailed) {
      await _draftDao.updateSyncStatus(auditId, SyncStatus.failed.key);
    } else if (hasPending) {
      await _draftDao.updateSyncStatus(auditId, SyncStatus.pending.key);
    } else {
      await _draftDao.updateSyncStatus(
        auditId,
        SyncStatus.synced.key,
        lastSyncedAt: DateTime.now(),
      );
    }
  }

  // ---- Final Submission Workflow -------------------------------------------

  /// Validates Sections A–J + signature files, saves locally, syncs all pending
  /// sections & multipart PNG signatures, and submits to the backend.
  Future<SubmissionResult> submitAudit(
    AuditModel audit, {
    required bool isOnline,
  }) async {
    if (audit.status == AppConstants.stSubmitted) {
      return SubmissionResult.failure('This audit has already been submitted.');
    }
    if (_inFlightSubmissions.contains(audit.id)) {
      return SubmissionResult.failure(
        'Submission is already in progress for this audit.',
      );
    }

    // 1. Validate all required sections A–J
    final done = _validation.completedSections(audit);
    if (done < AppConstants.sections.length) {
      return SubmissionResult.failure(
        'Complete all sections before submitting ($done of ${AppConstants.sections.length} done).',
      );
    }

    // 2. Validate signature PNG files exist on disk for all signed roles
    for (final signoff in audit.signoffs) {
      if (!signoff.isSigned) {
        return SubmissionResult.failure(
          'Missing signature for ${signoff.role}.',
        );
      }
      final path = signoff.signatureImagePath;
      if (path == null || path.isEmpty || !_files.existsSync(path)) {
        return SubmissionResult.failure(
          'Signature PNG file is missing for ${signoff.role}. Please re-capture it.',
        );
      }
    }

    // 3. Always save latest local data before checking network
    await saveAllSections(audit, enqueueSync: true);

    // 4. Require internet connectivity for final submission
    if (!isOnline) {
      return SubmissionResult.offline();
    }
    if (!_api.isConfigured) {
      return SubmissionResult.failure(
        'Backend API URL is not configured. Your audit is safely saved locally and ready to submit once connected.',
      );
    }

    _inFlightSubmissions.add(audit.id);
    try {
      // 5. Sync all pending sections and upload signature PNGs
      final syncResult = await syncAudit(audit.id, isOnline: isOnline);
      if (syncResult.failedCount > 0) {
        return SubmissionResult.failure(
          syncResult.lastError ??
              'Could not synchronize all sections and signatures. Please retry.',
        );
      }

      // 6. Send final submit request with idempotency key
      final res = await _api.submitAudit(
        auditId: audit.id,
        idempotencyKey: 'submit_${audit.id}',
        payload: audit.toJson(),
      );

      // 7. Mark submitted ONLY after backend confirmation
      audit.status = AppConstants.stSubmitted;
      audit.syncStatus = SyncStatus.synced.key;
      audit.lastSyncedAt = DateTime.now();
      audit.serverId = res.serverId ?? audit.serverId;

      await _draftDao.updateAuditStatus(audit.id, AppConstants.stSubmitted);
      await _draftDao.updateSyncStatus(
        audit.id,
        SyncStatus.synced.key,
        serverId: audit.serverId,
        lastSyncedAt: audit.lastSyncedAt,
        serverVersion: res.serverVersion,
        serverUpdatedAt: res.serverUpdatedAt,
      );

      return SubmissionResult.ok();
    } on ApiException catch (e) {
      return SubmissionResult.failure(
        e.message,
        isConflict: e.isConflict,
      );
    } catch (e) {
      return SubmissionResult.failure('Submission failed: $e');
    } finally {
      _inFlightSubmissions.remove(audit.id);
    }
  }

  // ---- Model Reconstruction ------------------------------------------------

  AuditModel _reconstructAudit(
    AuditDraft draft,
    List<AuditSection> sections,
  ) {
    final model = AuditModel(
      id: draft.auditId,
      serverId: draft.serverId,
      status: draft.status,
      syncStatus: draft.syncStatus,
      isSample: draft.isSample,
      createdAt: draft.createdAt,
      updatedAt: draft.updatedAt,
      lastSyncedAt: draft.lastSyncedAt,
      saveCount: draft.saveCount,
      version: draft.localVersion,
    );

    for (final sec in sections) {
      try {
        final decoded = jsonDecode(sec.sectionData);
        if (decoded is Map<String, dynamic>) {
          model.applySectionJson(sec.sectionKey, decoded);
        }
      } catch (_) {
        // Preserve defaults if a section JSON is corrupted.
      }
    }
    return model;
  }
}
