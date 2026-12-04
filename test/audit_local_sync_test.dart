import 'dart:io';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meepl_air_quality_audit/data/repositories/audit_repository.dart';
import 'package:meepl_air_quality_audit/data/services/api/api_client.dart';
import 'package:meepl_air_quality_audit/data/services/api/audit_api_service.dart';
import 'package:meepl_air_quality_audit/data/services/local_file_service.dart';
import 'package:meepl_air_quality_audit/data/services/validation_service.dart';
import 'package:meepl_air_quality_audit/models/audit_model.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/constants/audit_status.dart';
import 'package:meepl_air_quality_audit/utils/local_storage/local_database.dart';

class _FakeAuditApiService extends AuditApiService {
  _FakeAuditApiService() : super(isConfiguredOverride: () => true);

  bool failNextNetwork = false;
  bool failNextConflict = false;
  int createCalls = 0;
  int sectionUpsertCalls = 0;
  int fileUploadCalls = 0;
  int submitCalls = 0;
  final List<String> uploadedFilePaths = <String>[];
  Future<void> Function()? onBeforeSectionUpsert;

  @override
  Future<SyncApiResponse> createDraft({
    required String auditId,
    required String idempotencyKey,
    required Map<String, dynamic> metadata,
  }) async {
    createCalls++;
    if (failNextNetwork) {
      throw const ApiException(
        message: 'Simulated offline error',
        isNetworkError: true,
      );
    }
    return SyncApiResponse(
      serverId: 'srv_$auditId',
      serverVersion: 1,
      serverUpdatedAt: DateTime.now(),
    );
  }

  @override
  Future<SyncApiResponse> upsertSection({
    required String auditId,
    required String sectionKey,
    required Map<String, dynamic> sectionData,
    required int localVersion,
    required String idempotencyKey,
    DateTime? lastSyncedAt,
  }) async {
    if (onBeforeSectionUpsert != null) {
      await onBeforeSectionUpsert!();
    }
    sectionUpsertCalls++;
    if (failNextNetwork) {
      throw const ApiException(
        message: 'Network disconnected during sync',
        isNetworkError: true,
      );
    }
    if (failNextConflict) {
      throw const ApiException(
        message: 'Version conflict with server',
        statusCode: 409,
        isConflict: true,
      );
    }
    return SyncApiResponse(
      serverVersion: localVersion,
      serverUpdatedAt: DateTime.now(),
    );
  }

  @override
  Future<SyncApiResponse> uploadFile({
    required String auditId,
    required String sectionKey,
    required String roleOrKey,
    required String filePath,
    required String idempotencyKey,
  }) async {
    fileUploadCalls++;
    if (failNextNetwork) {
      throw const ApiException(
        message: 'Network error uploading signature',
        isNetworkError: true,
      );
    }
    uploadedFilePaths.add(filePath);
    return SyncApiResponse(
      remoteUrl: 'https://example.invalid/files/$auditId/$roleOrKey.png',
      serverUpdatedAt: DateTime.now(),
    );
  }

  @override
  Future<SyncApiResponse> submitAudit({
    required String auditId,
    required String idempotencyKey,
    required Map<String, dynamic> payload,
  }) async {
    submitCalls++;
    if (failNextNetwork) {
      throw const ApiException(
        message: 'Submit failed due to network',
        isNetworkError: true,
      );
    }
    return SyncApiResponse(
      serverId: 'srv_$auditId',
      serverVersion: 99,
      serverUpdatedAt: DateTime.now(),
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late LocalDatabase db;
  late _FakeAuditApiService api;
  late LocalFileService files;
  late ValidationService validation;
  late AuditRepository repo;
  late Directory tempDir;

  setUp(() async {
    db = LocalDatabase.forTesting(NativeDatabase.memory());
    api = _FakeAuditApiService();
    files = LocalFileService();
    validation = ValidationService();
    repo = AuditRepository(
      database: db,
      apiService: api,
      fileService: files,
      validationService: validation,
    );
    tempDir = await Directory.systemTemp.createTemp('meepl_audit_test_');
  });

  tearDown(() async {
    await db.close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  Future<String> createDummyPng(String name) async {
    final file = File('${tempDir.path}${Platform.pathSeparator}$name.png');
    // Minimal valid PNG header bytes for file existence & multipart checks
    await file.writeAsBytes(
      Uint8List.fromList([137, 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 0]),
      flush: true,
    );
    return file.path;
  }

  void fillCompleteAudit(AuditModel a, List<String> signaturePaths) {
    final s = a.site;
    s.monitoringDate = DateTime(2026, 5, 1);
    s.reportNoSuffix = '2026/001';
    s.siteId = 'SITE-001';
    s.ward = 'K/East';
    s.developer = 'ABC Infra';
    s.projectName = 'Skyline Towers';
    s.address = 'Andheri East, Mumbai';
    s.contactName = 'Ramesh';
    s.contactMobile = '9876543210';
    s.costCategory = AppConstants.costBelow;
    s.monitorVendor = 'AeroSense';
    s.makeModel = 'AS-100';
    s.deviceId = 'DEV-1';
    s.installationDate = DateTime(2026, 1, 1);
    s.regLat = '19.11';
    s.regLng = '72.88';
    s.obsLat = '19.11';
    s.obsLng = '72.88';
    s.weather = 'Clear';
    s.siteStatus = 'Working';
    s.sensorStatus = 'Working';
    s.bamStatus = 'Working';
    s.auditType = AppConstants.type4h;
    s.windowFrom = '09:00';
    s.windowTo = '13:00';
    s.vanNumber = 'MH-01-AA-0001';
    s.auditEngineer = 'Eng A';
    s.fieldAssistant = 'Asst B';
    s.driver = 'Driver C';
    s.inletDistance = '2.5';
    s.sensorInletHeight = AppConstants.heightAbove;
    s.bamInletHeight = AppConstants.heightAbove;

    for (final i in a.instruments) {
      i.makeModel = 'Ref-1';
      i.serialNo = 'SN-1';
      i.lastCalibration = DateTime(2026, 2, 1);
    }
    for (final c in a.compliance) {
      c.answerYes = !c.isTamperCheck;
    }
    for (var i = 0; i < 4; i++) {
      a.hourly[i].timeSlot = '${9 + i}:00-${10 + i}:00';
      a.hourly[i].sensorPm10 = '100';
      a.hourly[i].bamPm10 = '95';
      a.hourly[i].sensorPm25 = '50';
      a.hourly[i].bamPm25 = '48';
    }
    a.statistical
      ..nPm10 = '4'
      ..nPm25 = '4'
      ..r2Pm10 = '0.85'
      ..r2Pm25 = '0.82'
      ..biasPm10 = '3.0'
      ..biasPm25 = '2.0'
      ..rmsePm10 = '4.5'
      ..rmsePm25 = '3.2';
    a.meteorological.temperature
      ..min = '28'
      ..max = '34'
      ..avg = '31';
    a.meteorological.humidity
      ..min = '55'
      ..max = '72'
      ..avg = '64';
    a.observation
      ..activities = 'Excavation'
      ..photoNumbers = '1, 2';
    a.conclusion
      ..selected = AppConstants.cCompliant
      ..recheck = AppConstants.recheckNo;

    for (var i = 0; i < a.signoffs.length; i++) {
      a.signoffs[i]
        ..name = 'Signer ${i + 1}'
        ..isSigned = true
        ..signatureImagePath = signaturePaths[i]
        ..signedDate = DateTime(2026, 5, 1)
        ..signedTime = '13:15';
    }
  }

  test('Offline draft creation, section-wise save, restart restoration, and sync', () async {
    // 1. Create new audit without internet
    final created = await repo.createNewDraft();
    expect(created.status, AppConstants.stDraft);
    expect(created.syncStatus, SyncStatus.pending.key);

    // 2. Fill Sections A, B, C offline
    created.site.siteId = 'BMC-101';
    created.site.projectName = 'Offline Site';
    await repo.saveSection(created, 0);

    created.instruments.first.makeModel = 'BAM-Pro';
    await repo.saveSection(created, 1);

    created.compliance.first.answerYes = true;
    await repo.saveSection(created, 2);

    // Sync while offline does nothing and preserves pending queue
    final offlineSync = await repo.syncAllPending(isOnline: false);
    expect(offlineSync.syncedCount, 0);
    expect(await repo.pendingSyncCount(), greaterThan(0));

    // 3. Simulate app restart with a fresh repository reading the same SQLite DB
    final restartedRepo = AuditRepository(
      database: db,
      apiService: api,
      fileService: files,
      validationService: validation,
    );
    final restoredList = await restartedRepo.loadAllAudits(seedDemoIfEmpty: false);
    expect(restoredList.length, 1);
    final restored = restoredList.first;
    expect(restored.id, created.id);
    expect(restored.site.siteId, 'BMC-101');
    expect(restored.site.projectName, 'Offline Site');
    expect(restored.instruments.first.makeModel, 'BAM-Pro');
    expect(restored.compliance.first.answerYes, true);

    // 4. Connect to internet -> pending sections sync
    final onlineSync = await restartedRepo.syncAllPending(isOnline: true);
    expect(onlineSync.failedCount, 0);
    expect(onlineSync.syncedCount, greaterThanOrEqualTo(4)); // create + SA + SB + SC
    expect(await restartedRepo.pendingSyncCount(), 0);

    final afterSync = await restartedRepo.loadAuditById(created.id);
    expect(afterSync!.syncStatus, SyncStatus.synced.key);

    // 5. Edit an already synchronized section -> re-queues & syncs again
    afterSync.site.ward = 'H/West';
    await restartedRepo.saveSection(afterSync, 0);
    expect(await restartedRepo.pendingSyncCount(), 1);

    final resync = await restartedRepo.syncAllPending(isOnline: true);
    expect(resync.syncedCount, 1);
    expect(await restartedRepo.pendingSyncCount(), 0);
  });

  test('Disconnect during sync retains local data and resumes on reconnect', () async {
    final draft = await repo.createNewDraft();
    draft.site.siteId = 'BMC-202';
    await repo.saveSection(draft, 0);

    // Simulate network drop during sync
    api.failNextNetwork = true;
    final failedRun = await repo.syncAllPending(isOnline: true);
    expect(failedRun.failedCount, greaterThan(0));

    final localStillSafe = await repo.loadAuditById(draft.id);
    expect(localStillSafe!.site.siteId, 'BMC-202');

    // Reconnect and resume
    api.failNextNetwork = false;
    final resumedRun = await repo.syncAllPending(isOnline: true);
    expect(resumedRun.failedCount, 0);
    expect(await repo.pendingSyncCount(), 0);
  });

  test('Concurrent local edit during sync is NOT marked synced and re-queues', () async {
    final draft = await repo.createNewDraft();
    draft.site.siteId = 'V1';
    await repo.saveSection(draft, 0);

    // While upsertSection is in flight, simulate user editing Section A to 'V2'
    var injectedEdit = false;
    api.onBeforeSectionUpsert = () async {
      if (!injectedEdit) {
        injectedEdit = true;
        draft.site.siteId = 'V2';
        await repo.saveSection(draft, 0, enqueueSync: false);
      }
    };

    await repo.syncAudit(draft.id, isOnline: true);

    final statuses = await repo.loadSectionSyncStatuses(draft.id);
    expect(statuses[AuditSectionKeys.sa], isNot(SyncStatus.synced.key));
    expect(await repo.pendingSyncCount(), greaterThan(0));

    // Next sync uploads V2 and marks synced
    api.onBeforeSectionUpsert = null;
    await repo.syncAudit(draft.id, isOnline: true);
    final finalStatuses = await repo.loadSectionSyncStatuses(draft.id);
    expect(finalStatuses[AuditSectionKeys.sa], SyncStatus.synced.key);
  });

  test('Final submit requires internet, uploads signature PNGs, and prevents duplicates', () async {
    final draft = await repo.createNewDraft();
    final sigPaths = <String>[
      for (var i = 1; i <= 4; i++) await createDummyPng('sig_role$i'),
    ];
    fillCompleteAudit(draft, sigPaths);
    await repo.saveAllSections(draft);

    // Offline submit fails safely without marking Submitted
    final offlineResult = await repo.submitAudit(draft, isOnline: false);
    expect(offlineResult.success, false);
    expect(offlineResult.isOffline, true);
    expect(draft.status, isNot(AppConstants.stSubmitted));

    // Online submit syncs sections, uploads 4 PNGs, and marks Submitted
    final onlineResult = await repo.submitAudit(draft, isOnline: true);
    expect(onlineResult.success, true);
    expect(draft.status, AppConstants.stSubmitted);
    expect(api.fileUploadCalls, 4);
    expect(api.submitCalls, 1);

    // Duplicate submission is blocked
    final dupResult = await repo.submitAudit(draft, isOnline: true);
    expect(dupResult.success, false);
    expect(api.submitCalls, 1);

    // Delete draft removes DB records and local PNG files
    await repo.deleteDraft(draft);
    expect(await repo.loadAuditById(draft.id), isNull);
    for (final p in sigPaths) {
      expect(File(p).existsSync(), false);
    }
  });
}
