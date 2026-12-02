import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'package:meepl_air_quality_audit/utils/local_storage/audit_draft_dao.dart';
import 'package:meepl_air_quality_audit/utils/local_storage/audit_section_dao.dart';
import 'package:meepl_air_quality_audit/utils/local_storage/audit_sync_dao.dart';

part 'local_database.g.dart';

/// Local SQLite table for audit draft metadata and overall status.
class AuditDrafts extends Table {
  TextColumn get auditId => text()();
  TextColumn get serverId => text().nullable()();
  TextColumn get siteId => text().withDefault(const Constant(''))();
  TextColumn get projectName => text().withDefault(const Constant(''))();
  TextColumn get auditType => text().withDefault(const Constant(''))();
  TextColumn get ward => text().withDefault(const Constant(''))();
  TextColumn get status => text().withDefault(const Constant('Draft'))();
  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();
  BoolColumn get isSample => boolean().withDefault(const Constant(false))();
  IntColumn get saveCount => integer().withDefault(const Constant(0))();
  IntColumn get localVersion => integer().withDefault(const Constant(1))();
  IntColumn get serverVersion => integer().nullable()();
  IntColumn get completedSections => integer().withDefault(const Constant(0))();
  IntColumn get progressPercent => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();
  DateTimeColumn get serverUpdatedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {auditId};
}

/// Local SQLite table for independent section-wise persistence (SA–SJ).
class AuditSections extends Table {
  TextColumn get auditId => text()();
  TextColumn get sectionKey => text()();
  TextColumn get sectionData => text()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();
  IntColumn get localVersion => integer().withDefault(const Constant(1))();
  IntColumn get syncedVersion => integer().withDefault(const Constant(0))();
  DateTimeColumn get serverUpdatedAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {auditId, sectionKey};
}

/// Persistent queue for pending backend synchronization operations.
class AuditSyncQueue extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get auditId => text()();
  TextColumn get sectionKey => text().nullable()();
  TextColumn get operation => text()();
  TextColumn get idempotencyKey => text()();
  IntColumn get targetVersion => integer().withDefault(const Constant(1))();
  TextColumn get payload => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Tracks local signature PNGs and supporting attachments for upload.
class AuditFiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get auditId => text()();
  TextColumn get sectionKey => text()();
  TextColumn get roleOrKey => text()();
  TextColumn get localPath => text()();
  TextColumn get remoteUrl => text().nullable()();
  TextColumn get uploadStatus => text().withDefault(const Constant('pending'))();
  DateTimeColumn get uploadedAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime()();
}

@DriftDatabase(
  tables: [AuditDrafts, AuditSections, AuditSyncQueue, AuditFiles],
  daos: [AuditDraftDao, AuditSectionDao, AuditSyncDao],
)
class LocalDatabase extends _$LocalDatabase {
  LocalDatabase() : super(_openConnection());

  /// Named constructor for unit and widget tests using an in-memory database.
  LocalDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async => m.createAll(),
        onUpgrade: (m, from, to) async {},
      );
}

LazyDatabase _openConnection() {
  if (Platform.environment.containsKey('FLUTTER_TEST')) {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    return LazyDatabase(() async => NativeDatabase.memory());
  }
  return LazyDatabase(() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final dbFile = File(p.join(dir.path, 'meepl_audit_local.sqlite'));
      return NativeDatabase.createInBackground(dbFile);
    } catch (_) {
      // Fallback for test environments without path_provider channels.
      return NativeDatabase.memory();
    }
  });
}
