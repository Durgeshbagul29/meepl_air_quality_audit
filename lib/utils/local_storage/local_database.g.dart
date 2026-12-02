// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_database.dart';

// ignore_for_file: type=lint
class $AuditDraftsTable extends AuditDrafts
    with TableInfo<$AuditDraftsTable, AuditDraft> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditDraftsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _auditIdMeta =
      const VerificationMeta('auditId');
  @override
  late final GeneratedColumn<String> auditId = GeneratedColumn<String>(
      'audit_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _serverIdMeta =
      const VerificationMeta('serverId');
  @override
  late final GeneratedColumn<String> serverId = GeneratedColumn<String>(
      'server_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _siteIdMeta = const VerificationMeta('siteId');
  @override
  late final GeneratedColumn<String> siteId = GeneratedColumn<String>(
      'site_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _projectNameMeta =
      const VerificationMeta('projectName');
  @override
  late final GeneratedColumn<String> projectName = GeneratedColumn<String>(
      'project_name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _auditTypeMeta =
      const VerificationMeta('auditType');
  @override
  late final GeneratedColumn<String> auditType = GeneratedColumn<String>(
      'audit_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _wardMeta = const VerificationMeta('ward');
  @override
  late final GeneratedColumn<String> ward = GeneratedColumn<String>(
      'ward', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('Draft'));
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _isSampleMeta =
      const VerificationMeta('isSample');
  @override
  late final GeneratedColumn<bool> isSample = GeneratedColumn<bool>(
      'is_sample', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_sample" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _saveCountMeta =
      const VerificationMeta('saveCount');
  @override
  late final GeneratedColumn<int> saveCount = GeneratedColumn<int>(
      'save_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _localVersionMeta =
      const VerificationMeta('localVersion');
  @override
  late final GeneratedColumn<int> localVersion = GeneratedColumn<int>(
      'local_version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _serverVersionMeta =
      const VerificationMeta('serverVersion');
  @override
  late final GeneratedColumn<int> serverVersion = GeneratedColumn<int>(
      'server_version', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _completedSectionsMeta =
      const VerificationMeta('completedSections');
  @override
  late final GeneratedColumn<int> completedSections = GeneratedColumn<int>(
      'completed_sections', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _progressPercentMeta =
      const VerificationMeta('progressPercent');
  @override
  late final GeneratedColumn<int> progressPercent = GeneratedColumn<int>(
      'progress_percent', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _serverUpdatedAtMeta =
      const VerificationMeta('serverUpdatedAt');
  @override
  late final GeneratedColumn<DateTime> serverUpdatedAt =
      GeneratedColumn<DateTime>('server_updated_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        auditId,
        serverId,
        siteId,
        projectName,
        auditType,
        ward,
        status,
        syncStatus,
        isSample,
        saveCount,
        localVersion,
        serverVersion,
        completedSections,
        progressPercent,
        createdAt,
        updatedAt,
        lastSyncedAt,
        serverUpdatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_drafts';
  @override
  VerificationContext validateIntegrity(Insertable<AuditDraft> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('audit_id')) {
      context.handle(_auditIdMeta,
          auditId.isAcceptableOrUnknown(data['audit_id']!, _auditIdMeta));
    } else if (isInserting) {
      context.missing(_auditIdMeta);
    }
    if (data.containsKey('server_id')) {
      context.handle(_serverIdMeta,
          serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta));
    }
    if (data.containsKey('site_id')) {
      context.handle(_siteIdMeta,
          siteId.isAcceptableOrUnknown(data['site_id']!, _siteIdMeta));
    }
    if (data.containsKey('project_name')) {
      context.handle(
          _projectNameMeta,
          projectName.isAcceptableOrUnknown(
              data['project_name']!, _projectNameMeta));
    }
    if (data.containsKey('audit_type')) {
      context.handle(_auditTypeMeta,
          auditType.isAcceptableOrUnknown(data['audit_type']!, _auditTypeMeta));
    }
    if (data.containsKey('ward')) {
      context.handle(
          _wardMeta, ward.isAcceptableOrUnknown(data['ward']!, _wardMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('is_sample')) {
      context.handle(_isSampleMeta,
          isSample.isAcceptableOrUnknown(data['is_sample']!, _isSampleMeta));
    }
    if (data.containsKey('save_count')) {
      context.handle(_saveCountMeta,
          saveCount.isAcceptableOrUnknown(data['save_count']!, _saveCountMeta));
    }
    if (data.containsKey('local_version')) {
      context.handle(
          _localVersionMeta,
          localVersion.isAcceptableOrUnknown(
              data['local_version']!, _localVersionMeta));
    }
    if (data.containsKey('server_version')) {
      context.handle(
          _serverVersionMeta,
          serverVersion.isAcceptableOrUnknown(
              data['server_version']!, _serverVersionMeta));
    }
    if (data.containsKey('completed_sections')) {
      context.handle(
          _completedSectionsMeta,
          completedSections.isAcceptableOrUnknown(
              data['completed_sections']!, _completedSectionsMeta));
    }
    if (data.containsKey('progress_percent')) {
      context.handle(
          _progressPercentMeta,
          progressPercent.isAcceptableOrUnknown(
              data['progress_percent']!, _progressPercentMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    if (data.containsKey('server_updated_at')) {
      context.handle(
          _serverUpdatedAtMeta,
          serverUpdatedAt.isAcceptableOrUnknown(
              data['server_updated_at']!, _serverUpdatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {auditId};
  @override
  AuditDraft map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditDraft(
      auditId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}audit_id'])!,
      serverId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}server_id']),
      siteId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}site_id'])!,
      projectName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}project_name'])!,
      auditType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}audit_type'])!,
      ward: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}ward'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      isSample: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_sample'])!,
      saveCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}save_count'])!,
      localVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}local_version'])!,
      serverVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}server_version']),
      completedSections: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}completed_sections'])!,
      progressPercent: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}progress_percent'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at']),
      serverUpdatedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}server_updated_at']),
    );
  }

  @override
  $AuditDraftsTable createAlias(String alias) {
    return $AuditDraftsTable(attachedDatabase, alias);
  }
}

class AuditDraft extends DataClass implements Insertable<AuditDraft> {
  final String auditId;
  final String? serverId;
  final String siteId;
  final String projectName;
  final String auditType;
  final String ward;
  final String status;
  final String syncStatus;
  final bool isSample;
  final int saveCount;
  final int localVersion;
  final int? serverVersion;
  final int completedSections;
  final int progressPercent;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? lastSyncedAt;
  final DateTime? serverUpdatedAt;
  const AuditDraft(
      {required this.auditId,
      this.serverId,
      required this.siteId,
      required this.projectName,
      required this.auditType,
      required this.ward,
      required this.status,
      required this.syncStatus,
      required this.isSample,
      required this.saveCount,
      required this.localVersion,
      this.serverVersion,
      required this.completedSections,
      required this.progressPercent,
      required this.createdAt,
      required this.updatedAt,
      this.lastSyncedAt,
      this.serverUpdatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['audit_id'] = Variable<String>(auditId);
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<String>(serverId);
    }
    map['site_id'] = Variable<String>(siteId);
    map['project_name'] = Variable<String>(projectName);
    map['audit_type'] = Variable<String>(auditType);
    map['ward'] = Variable<String>(ward);
    map['status'] = Variable<String>(status);
    map['sync_status'] = Variable<String>(syncStatus);
    map['is_sample'] = Variable<bool>(isSample);
    map['save_count'] = Variable<int>(saveCount);
    map['local_version'] = Variable<int>(localVersion);
    if (!nullToAbsent || serverVersion != null) {
      map['server_version'] = Variable<int>(serverVersion);
    }
    map['completed_sections'] = Variable<int>(completedSections);
    map['progress_percent'] = Variable<int>(progressPercent);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    if (!nullToAbsent || serverUpdatedAt != null) {
      map['server_updated_at'] = Variable<DateTime>(serverUpdatedAt);
    }
    return map;
  }

  AuditDraftsCompanion toCompanion(bool nullToAbsent) {
    return AuditDraftsCompanion(
      auditId: Value(auditId),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      siteId: Value(siteId),
      projectName: Value(projectName),
      auditType: Value(auditType),
      ward: Value(ward),
      status: Value(status),
      syncStatus: Value(syncStatus),
      isSample: Value(isSample),
      saveCount: Value(saveCount),
      localVersion: Value(localVersion),
      serverVersion: serverVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(serverVersion),
      completedSections: Value(completedSections),
      progressPercent: Value(progressPercent),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      serverUpdatedAt: serverUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(serverUpdatedAt),
    );
  }

  factory AuditDraft.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditDraft(
      auditId: serializer.fromJson<String>(json['auditId']),
      serverId: serializer.fromJson<String?>(json['serverId']),
      siteId: serializer.fromJson<String>(json['siteId']),
      projectName: serializer.fromJson<String>(json['projectName']),
      auditType: serializer.fromJson<String>(json['auditType']),
      ward: serializer.fromJson<String>(json['ward']),
      status: serializer.fromJson<String>(json['status']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      isSample: serializer.fromJson<bool>(json['isSample']),
      saveCount: serializer.fromJson<int>(json['saveCount']),
      localVersion: serializer.fromJson<int>(json['localVersion']),
      serverVersion: serializer.fromJson<int?>(json['serverVersion']),
      completedSections: serializer.fromJson<int>(json['completedSections']),
      progressPercent: serializer.fromJson<int>(json['progressPercent']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
      serverUpdatedAt: serializer.fromJson<DateTime?>(json['serverUpdatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'auditId': serializer.toJson<String>(auditId),
      'serverId': serializer.toJson<String?>(serverId),
      'siteId': serializer.toJson<String>(siteId),
      'projectName': serializer.toJson<String>(projectName),
      'auditType': serializer.toJson<String>(auditType),
      'ward': serializer.toJson<String>(ward),
      'status': serializer.toJson<String>(status),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'isSample': serializer.toJson<bool>(isSample),
      'saveCount': serializer.toJson<int>(saveCount),
      'localVersion': serializer.toJson<int>(localVersion),
      'serverVersion': serializer.toJson<int?>(serverVersion),
      'completedSections': serializer.toJson<int>(completedSections),
      'progressPercent': serializer.toJson<int>(progressPercent),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
      'serverUpdatedAt': serializer.toJson<DateTime?>(serverUpdatedAt),
    };
  }

  AuditDraft copyWith(
          {String? auditId,
          Value<String?> serverId = const Value.absent(),
          String? siteId,
          String? projectName,
          String? auditType,
          String? ward,
          String? status,
          String? syncStatus,
          bool? isSample,
          int? saveCount,
          int? localVersion,
          Value<int?> serverVersion = const Value.absent(),
          int? completedSections,
          int? progressPercent,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> lastSyncedAt = const Value.absent(),
          Value<DateTime?> serverUpdatedAt = const Value.absent()}) =>
      AuditDraft(
        auditId: auditId ?? this.auditId,
        serverId: serverId.present ? serverId.value : this.serverId,
        siteId: siteId ?? this.siteId,
        projectName: projectName ?? this.projectName,
        auditType: auditType ?? this.auditType,
        ward: ward ?? this.ward,
        status: status ?? this.status,
        syncStatus: syncStatus ?? this.syncStatus,
        isSample: isSample ?? this.isSample,
        saveCount: saveCount ?? this.saveCount,
        localVersion: localVersion ?? this.localVersion,
        serverVersion:
            serverVersion.present ? serverVersion.value : this.serverVersion,
        completedSections: completedSections ?? this.completedSections,
        progressPercent: progressPercent ?? this.progressPercent,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
        serverUpdatedAt: serverUpdatedAt.present
            ? serverUpdatedAt.value
            : this.serverUpdatedAt,
      );
  AuditDraft copyWithCompanion(AuditDraftsCompanion data) {
    return AuditDraft(
      auditId: data.auditId.present ? data.auditId.value : this.auditId,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      siteId: data.siteId.present ? data.siteId.value : this.siteId,
      projectName:
          data.projectName.present ? data.projectName.value : this.projectName,
      auditType: data.auditType.present ? data.auditType.value : this.auditType,
      ward: data.ward.present ? data.ward.value : this.ward,
      status: data.status.present ? data.status.value : this.status,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      isSample: data.isSample.present ? data.isSample.value : this.isSample,
      saveCount: data.saveCount.present ? data.saveCount.value : this.saveCount,
      localVersion: data.localVersion.present
          ? data.localVersion.value
          : this.localVersion,
      serverVersion: data.serverVersion.present
          ? data.serverVersion.value
          : this.serverVersion,
      completedSections: data.completedSections.present
          ? data.completedSections.value
          : this.completedSections,
      progressPercent: data.progressPercent.present
          ? data.progressPercent.value
          : this.progressPercent,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      serverUpdatedAt: data.serverUpdatedAt.present
          ? data.serverUpdatedAt.value
          : this.serverUpdatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditDraft(')
          ..write('auditId: $auditId, ')
          ..write('serverId: $serverId, ')
          ..write('siteId: $siteId, ')
          ..write('projectName: $projectName, ')
          ..write('auditType: $auditType, ')
          ..write('ward: $ward, ')
          ..write('status: $status, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('isSample: $isSample, ')
          ..write('saveCount: $saveCount, ')
          ..write('localVersion: $localVersion, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('completedSections: $completedSections, ')
          ..write('progressPercent: $progressPercent, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      auditId,
      serverId,
      siteId,
      projectName,
      auditType,
      ward,
      status,
      syncStatus,
      isSample,
      saveCount,
      localVersion,
      serverVersion,
      completedSections,
      progressPercent,
      createdAt,
      updatedAt,
      lastSyncedAt,
      serverUpdatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditDraft &&
          other.auditId == this.auditId &&
          other.serverId == this.serverId &&
          other.siteId == this.siteId &&
          other.projectName == this.projectName &&
          other.auditType == this.auditType &&
          other.ward == this.ward &&
          other.status == this.status &&
          other.syncStatus == this.syncStatus &&
          other.isSample == this.isSample &&
          other.saveCount == this.saveCount &&
          other.localVersion == this.localVersion &&
          other.serverVersion == this.serverVersion &&
          other.completedSections == this.completedSections &&
          other.progressPercent == this.progressPercent &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.serverUpdatedAt == this.serverUpdatedAt);
}

class AuditDraftsCompanion extends UpdateCompanion<AuditDraft> {
  final Value<String> auditId;
  final Value<String?> serverId;
  final Value<String> siteId;
  final Value<String> projectName;
  final Value<String> auditType;
  final Value<String> ward;
  final Value<String> status;
  final Value<String> syncStatus;
  final Value<bool> isSample;
  final Value<int> saveCount;
  final Value<int> localVersion;
  final Value<int?> serverVersion;
  final Value<int> completedSections;
  final Value<int> progressPercent;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> lastSyncedAt;
  final Value<DateTime?> serverUpdatedAt;
  final Value<int> rowid;
  const AuditDraftsCompanion({
    this.auditId = const Value.absent(),
    this.serverId = const Value.absent(),
    this.siteId = const Value.absent(),
    this.projectName = const Value.absent(),
    this.auditType = const Value.absent(),
    this.ward = const Value.absent(),
    this.status = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.isSample = const Value.absent(),
    this.saveCount = const Value.absent(),
    this.localVersion = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.completedSections = const Value.absent(),
    this.progressPercent = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.serverUpdatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AuditDraftsCompanion.insert({
    required String auditId,
    this.serverId = const Value.absent(),
    this.siteId = const Value.absent(),
    this.projectName = const Value.absent(),
    this.auditType = const Value.absent(),
    this.ward = const Value.absent(),
    this.status = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.isSample = const Value.absent(),
    this.saveCount = const Value.absent(),
    this.localVersion = const Value.absent(),
    this.serverVersion = const Value.absent(),
    this.completedSections = const Value.absent(),
    this.progressPercent = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.lastSyncedAt = const Value.absent(),
    this.serverUpdatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : auditId = Value(auditId),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<AuditDraft> custom({
    Expression<String>? auditId,
    Expression<String>? serverId,
    Expression<String>? siteId,
    Expression<String>? projectName,
    Expression<String>? auditType,
    Expression<String>? ward,
    Expression<String>? status,
    Expression<String>? syncStatus,
    Expression<bool>? isSample,
    Expression<int>? saveCount,
    Expression<int>? localVersion,
    Expression<int>? serverVersion,
    Expression<int>? completedSections,
    Expression<int>? progressPercent,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? lastSyncedAt,
    Expression<DateTime>? serverUpdatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (auditId != null) 'audit_id': auditId,
      if (serverId != null) 'server_id': serverId,
      if (siteId != null) 'site_id': siteId,
      if (projectName != null) 'project_name': projectName,
      if (auditType != null) 'audit_type': auditType,
      if (ward != null) 'ward': ward,
      if (status != null) 'status': status,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (isSample != null) 'is_sample': isSample,
      if (saveCount != null) 'save_count': saveCount,
      if (localVersion != null) 'local_version': localVersion,
      if (serverVersion != null) 'server_version': serverVersion,
      if (completedSections != null) 'completed_sections': completedSections,
      if (progressPercent != null) 'progress_percent': progressPercent,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (serverUpdatedAt != null) 'server_updated_at': serverUpdatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AuditDraftsCompanion copyWith(
      {Value<String>? auditId,
      Value<String?>? serverId,
      Value<String>? siteId,
      Value<String>? projectName,
      Value<String>? auditType,
      Value<String>? ward,
      Value<String>? status,
      Value<String>? syncStatus,
      Value<bool>? isSample,
      Value<int>? saveCount,
      Value<int>? localVersion,
      Value<int?>? serverVersion,
      Value<int>? completedSections,
      Value<int>? progressPercent,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? lastSyncedAt,
      Value<DateTime?>? serverUpdatedAt,
      Value<int>? rowid}) {
    return AuditDraftsCompanion(
      auditId: auditId ?? this.auditId,
      serverId: serverId ?? this.serverId,
      siteId: siteId ?? this.siteId,
      projectName: projectName ?? this.projectName,
      auditType: auditType ?? this.auditType,
      ward: ward ?? this.ward,
      status: status ?? this.status,
      syncStatus: syncStatus ?? this.syncStatus,
      isSample: isSample ?? this.isSample,
      saveCount: saveCount ?? this.saveCount,
      localVersion: localVersion ?? this.localVersion,
      serverVersion: serverVersion ?? this.serverVersion,
      completedSections: completedSections ?? this.completedSections,
      progressPercent: progressPercent ?? this.progressPercent,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      serverUpdatedAt: serverUpdatedAt ?? this.serverUpdatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (auditId.present) {
      map['audit_id'] = Variable<String>(auditId.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<String>(serverId.value);
    }
    if (siteId.present) {
      map['site_id'] = Variable<String>(siteId.value);
    }
    if (projectName.present) {
      map['project_name'] = Variable<String>(projectName.value);
    }
    if (auditType.present) {
      map['audit_type'] = Variable<String>(auditType.value);
    }
    if (ward.present) {
      map['ward'] = Variable<String>(ward.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (isSample.present) {
      map['is_sample'] = Variable<bool>(isSample.value);
    }
    if (saveCount.present) {
      map['save_count'] = Variable<int>(saveCount.value);
    }
    if (localVersion.present) {
      map['local_version'] = Variable<int>(localVersion.value);
    }
    if (serverVersion.present) {
      map['server_version'] = Variable<int>(serverVersion.value);
    }
    if (completedSections.present) {
      map['completed_sections'] = Variable<int>(completedSections.value);
    }
    if (progressPercent.present) {
      map['progress_percent'] = Variable<int>(progressPercent.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (serverUpdatedAt.present) {
      map['server_updated_at'] = Variable<DateTime>(serverUpdatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditDraftsCompanion(')
          ..write('auditId: $auditId, ')
          ..write('serverId: $serverId, ')
          ..write('siteId: $siteId, ')
          ..write('projectName: $projectName, ')
          ..write('auditType: $auditType, ')
          ..write('ward: $ward, ')
          ..write('status: $status, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('isSample: $isSample, ')
          ..write('saveCount: $saveCount, ')
          ..write('localVersion: $localVersion, ')
          ..write('serverVersion: $serverVersion, ')
          ..write('completedSections: $completedSections, ')
          ..write('progressPercent: $progressPercent, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AuditSectionsTable extends AuditSections
    with TableInfo<$AuditSectionsTable, AuditSection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditSectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _auditIdMeta =
      const VerificationMeta('auditId');
  @override
  late final GeneratedColumn<String> auditId = GeneratedColumn<String>(
      'audit_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sectionKeyMeta =
      const VerificationMeta('sectionKey');
  @override
  late final GeneratedColumn<String> sectionKey = GeneratedColumn<String>(
      'section_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sectionDataMeta =
      const VerificationMeta('sectionData');
  @override
  late final GeneratedColumn<String> sectionData = GeneratedColumn<String>(
      'section_data', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isCompletedMeta =
      const VerificationMeta('isCompleted');
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
      'is_completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_completed" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _localVersionMeta =
      const VerificationMeta('localVersion');
  @override
  late final GeneratedColumn<int> localVersion = GeneratedColumn<int>(
      'local_version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _syncedVersionMeta =
      const VerificationMeta('syncedVersion');
  @override
  late final GeneratedColumn<int> syncedVersion = GeneratedColumn<int>(
      'synced_version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _serverUpdatedAtMeta =
      const VerificationMeta('serverUpdatedAt');
  @override
  late final GeneratedColumn<DateTime> serverUpdatedAt =
      GeneratedColumn<DateTime>('server_updated_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        auditId,
        sectionKey,
        sectionData,
        isCompleted,
        syncStatus,
        localVersion,
        syncedVersion,
        serverUpdatedAt,
        updatedAt,
        lastSyncedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_sections';
  @override
  VerificationContext validateIntegrity(Insertable<AuditSection> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('audit_id')) {
      context.handle(_auditIdMeta,
          auditId.isAcceptableOrUnknown(data['audit_id']!, _auditIdMeta));
    } else if (isInserting) {
      context.missing(_auditIdMeta);
    }
    if (data.containsKey('section_key')) {
      context.handle(
          _sectionKeyMeta,
          sectionKey.isAcceptableOrUnknown(
              data['section_key']!, _sectionKeyMeta));
    } else if (isInserting) {
      context.missing(_sectionKeyMeta);
    }
    if (data.containsKey('section_data')) {
      context.handle(
          _sectionDataMeta,
          sectionData.isAcceptableOrUnknown(
              data['section_data']!, _sectionDataMeta));
    } else if (isInserting) {
      context.missing(_sectionDataMeta);
    }
    if (data.containsKey('is_completed')) {
      context.handle(
          _isCompletedMeta,
          isCompleted.isAcceptableOrUnknown(
              data['is_completed']!, _isCompletedMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('local_version')) {
      context.handle(
          _localVersionMeta,
          localVersion.isAcceptableOrUnknown(
              data['local_version']!, _localVersionMeta));
    }
    if (data.containsKey('synced_version')) {
      context.handle(
          _syncedVersionMeta,
          syncedVersion.isAcceptableOrUnknown(
              data['synced_version']!, _syncedVersionMeta));
    }
    if (data.containsKey('server_updated_at')) {
      context.handle(
          _serverUpdatedAtMeta,
          serverUpdatedAt.isAcceptableOrUnknown(
              data['server_updated_at']!, _serverUpdatedAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {auditId, sectionKey};
  @override
  AuditSection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditSection(
      auditId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}audit_id'])!,
      sectionKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}section_key'])!,
      sectionData: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}section_data'])!,
      isCompleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_completed'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      localVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}local_version'])!,
      syncedVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}synced_version'])!,
      serverUpdatedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}server_updated_at']),
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at']),
    );
  }

  @override
  $AuditSectionsTable createAlias(String alias) {
    return $AuditSectionsTable(attachedDatabase, alias);
  }
}

class AuditSection extends DataClass implements Insertable<AuditSection> {
  final String auditId;
  final String sectionKey;
  final String sectionData;
  final bool isCompleted;
  final String syncStatus;
  final int localVersion;
  final int syncedVersion;
  final DateTime? serverUpdatedAt;
  final DateTime updatedAt;
  final DateTime? lastSyncedAt;
  const AuditSection(
      {required this.auditId,
      required this.sectionKey,
      required this.sectionData,
      required this.isCompleted,
      required this.syncStatus,
      required this.localVersion,
      required this.syncedVersion,
      this.serverUpdatedAt,
      required this.updatedAt,
      this.lastSyncedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['audit_id'] = Variable<String>(auditId);
    map['section_key'] = Variable<String>(sectionKey);
    map['section_data'] = Variable<String>(sectionData);
    map['is_completed'] = Variable<bool>(isCompleted);
    map['sync_status'] = Variable<String>(syncStatus);
    map['local_version'] = Variable<int>(localVersion);
    map['synced_version'] = Variable<int>(syncedVersion);
    if (!nullToAbsent || serverUpdatedAt != null) {
      map['server_updated_at'] = Variable<DateTime>(serverUpdatedAt);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    return map;
  }

  AuditSectionsCompanion toCompanion(bool nullToAbsent) {
    return AuditSectionsCompanion(
      auditId: Value(auditId),
      sectionKey: Value(sectionKey),
      sectionData: Value(sectionData),
      isCompleted: Value(isCompleted),
      syncStatus: Value(syncStatus),
      localVersion: Value(localVersion),
      syncedVersion: Value(syncedVersion),
      serverUpdatedAt: serverUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(serverUpdatedAt),
      updatedAt: Value(updatedAt),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
    );
  }

  factory AuditSection.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditSection(
      auditId: serializer.fromJson<String>(json['auditId']),
      sectionKey: serializer.fromJson<String>(json['sectionKey']),
      sectionData: serializer.fromJson<String>(json['sectionData']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      localVersion: serializer.fromJson<int>(json['localVersion']),
      syncedVersion: serializer.fromJson<int>(json['syncedVersion']),
      serverUpdatedAt: serializer.fromJson<DateTime?>(json['serverUpdatedAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'auditId': serializer.toJson<String>(auditId),
      'sectionKey': serializer.toJson<String>(sectionKey),
      'sectionData': serializer.toJson<String>(sectionData),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'localVersion': serializer.toJson<int>(localVersion),
      'syncedVersion': serializer.toJson<int>(syncedVersion),
      'serverUpdatedAt': serializer.toJson<DateTime?>(serverUpdatedAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
    };
  }

  AuditSection copyWith(
          {String? auditId,
          String? sectionKey,
          String? sectionData,
          bool? isCompleted,
          String? syncStatus,
          int? localVersion,
          int? syncedVersion,
          Value<DateTime?> serverUpdatedAt = const Value.absent(),
          DateTime? updatedAt,
          Value<DateTime?> lastSyncedAt = const Value.absent()}) =>
      AuditSection(
        auditId: auditId ?? this.auditId,
        sectionKey: sectionKey ?? this.sectionKey,
        sectionData: sectionData ?? this.sectionData,
        isCompleted: isCompleted ?? this.isCompleted,
        syncStatus: syncStatus ?? this.syncStatus,
        localVersion: localVersion ?? this.localVersion,
        syncedVersion: syncedVersion ?? this.syncedVersion,
        serverUpdatedAt: serverUpdatedAt.present
            ? serverUpdatedAt.value
            : this.serverUpdatedAt,
        updatedAt: updatedAt ?? this.updatedAt,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
      );
  AuditSection copyWithCompanion(AuditSectionsCompanion data) {
    return AuditSection(
      auditId: data.auditId.present ? data.auditId.value : this.auditId,
      sectionKey:
          data.sectionKey.present ? data.sectionKey.value : this.sectionKey,
      sectionData:
          data.sectionData.present ? data.sectionData.value : this.sectionData,
      isCompleted:
          data.isCompleted.present ? data.isCompleted.value : this.isCompleted,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      localVersion: data.localVersion.present
          ? data.localVersion.value
          : this.localVersion,
      syncedVersion: data.syncedVersion.present
          ? data.syncedVersion.value
          : this.syncedVersion,
      serverUpdatedAt: data.serverUpdatedAt.present
          ? data.serverUpdatedAt.value
          : this.serverUpdatedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditSection(')
          ..write('auditId: $auditId, ')
          ..write('sectionKey: $sectionKey, ')
          ..write('sectionData: $sectionData, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('localVersion: $localVersion, ')
          ..write('syncedVersion: $syncedVersion, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      auditId,
      sectionKey,
      sectionData,
      isCompleted,
      syncStatus,
      localVersion,
      syncedVersion,
      serverUpdatedAt,
      updatedAt,
      lastSyncedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditSection &&
          other.auditId == this.auditId &&
          other.sectionKey == this.sectionKey &&
          other.sectionData == this.sectionData &&
          other.isCompleted == this.isCompleted &&
          other.syncStatus == this.syncStatus &&
          other.localVersion == this.localVersion &&
          other.syncedVersion == this.syncedVersion &&
          other.serverUpdatedAt == this.serverUpdatedAt &&
          other.updatedAt == this.updatedAt &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class AuditSectionsCompanion extends UpdateCompanion<AuditSection> {
  final Value<String> auditId;
  final Value<String> sectionKey;
  final Value<String> sectionData;
  final Value<bool> isCompleted;
  final Value<String> syncStatus;
  final Value<int> localVersion;
  final Value<int> syncedVersion;
  final Value<DateTime?> serverUpdatedAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> lastSyncedAt;
  final Value<int> rowid;
  const AuditSectionsCompanion({
    this.auditId = const Value.absent(),
    this.sectionKey = const Value.absent(),
    this.sectionData = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.localVersion = const Value.absent(),
    this.syncedVersion = const Value.absent(),
    this.serverUpdatedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AuditSectionsCompanion.insert({
    required String auditId,
    required String sectionKey,
    required String sectionData,
    this.isCompleted = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.localVersion = const Value.absent(),
    this.syncedVersion = const Value.absent(),
    this.serverUpdatedAt = const Value.absent(),
    required DateTime updatedAt,
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : auditId = Value(auditId),
        sectionKey = Value(sectionKey),
        sectionData = Value(sectionData),
        updatedAt = Value(updatedAt);
  static Insertable<AuditSection> custom({
    Expression<String>? auditId,
    Expression<String>? sectionKey,
    Expression<String>? sectionData,
    Expression<bool>? isCompleted,
    Expression<String>? syncStatus,
    Expression<int>? localVersion,
    Expression<int>? syncedVersion,
    Expression<DateTime>? serverUpdatedAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? lastSyncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (auditId != null) 'audit_id': auditId,
      if (sectionKey != null) 'section_key': sectionKey,
      if (sectionData != null) 'section_data': sectionData,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (localVersion != null) 'local_version': localVersion,
      if (syncedVersion != null) 'synced_version': syncedVersion,
      if (serverUpdatedAt != null) 'server_updated_at': serverUpdatedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AuditSectionsCompanion copyWith(
      {Value<String>? auditId,
      Value<String>? sectionKey,
      Value<String>? sectionData,
      Value<bool>? isCompleted,
      Value<String>? syncStatus,
      Value<int>? localVersion,
      Value<int>? syncedVersion,
      Value<DateTime?>? serverUpdatedAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? lastSyncedAt,
      Value<int>? rowid}) {
    return AuditSectionsCompanion(
      auditId: auditId ?? this.auditId,
      sectionKey: sectionKey ?? this.sectionKey,
      sectionData: sectionData ?? this.sectionData,
      isCompleted: isCompleted ?? this.isCompleted,
      syncStatus: syncStatus ?? this.syncStatus,
      localVersion: localVersion ?? this.localVersion,
      syncedVersion: syncedVersion ?? this.syncedVersion,
      serverUpdatedAt: serverUpdatedAt ?? this.serverUpdatedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (auditId.present) {
      map['audit_id'] = Variable<String>(auditId.value);
    }
    if (sectionKey.present) {
      map['section_key'] = Variable<String>(sectionKey.value);
    }
    if (sectionData.present) {
      map['section_data'] = Variable<String>(sectionData.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (localVersion.present) {
      map['local_version'] = Variable<int>(localVersion.value);
    }
    if (syncedVersion.present) {
      map['synced_version'] = Variable<int>(syncedVersion.value);
    }
    if (serverUpdatedAt.present) {
      map['server_updated_at'] = Variable<DateTime>(serverUpdatedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditSectionsCompanion(')
          ..write('auditId: $auditId, ')
          ..write('sectionKey: $sectionKey, ')
          ..write('sectionData: $sectionData, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('localVersion: $localVersion, ')
          ..write('syncedVersion: $syncedVersion, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AuditSyncQueueTable extends AuditSyncQueue
    with TableInfo<$AuditSyncQueueTable, AuditSyncQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditSyncQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _auditIdMeta =
      const VerificationMeta('auditId');
  @override
  late final GeneratedColumn<String> auditId = GeneratedColumn<String>(
      'audit_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sectionKeyMeta =
      const VerificationMeta('sectionKey');
  @override
  late final GeneratedColumn<String> sectionKey = GeneratedColumn<String>(
      'section_key', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _operationMeta =
      const VerificationMeta('operation');
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
      'operation', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _idempotencyKeyMeta =
      const VerificationMeta('idempotencyKey');
  @override
  late final GeneratedColumn<String> idempotencyKey = GeneratedColumn<String>(
      'idempotency_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _targetVersionMeta =
      const VerificationMeta('targetVersion');
  @override
  late final GeneratedColumn<int> targetVersion = GeneratedColumn<int>(
      'target_version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _payloadMeta =
      const VerificationMeta('payload');
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
      'payload', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _retryCountMeta =
      const VerificationMeta('retryCount');
  @override
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
      'retry_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastErrorMeta =
      const VerificationMeta('lastError');
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
      'last_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        auditId,
        sectionKey,
        operation,
        idempotencyKey,
        targetVersion,
        payload,
        status,
        retryCount,
        lastError,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_sync_queue';
  @override
  VerificationContext validateIntegrity(Insertable<AuditSyncQueueData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('audit_id')) {
      context.handle(_auditIdMeta,
          auditId.isAcceptableOrUnknown(data['audit_id']!, _auditIdMeta));
    } else if (isInserting) {
      context.missing(_auditIdMeta);
    }
    if (data.containsKey('section_key')) {
      context.handle(
          _sectionKeyMeta,
          sectionKey.isAcceptableOrUnknown(
              data['section_key']!, _sectionKeyMeta));
    }
    if (data.containsKey('operation')) {
      context.handle(_operationMeta,
          operation.isAcceptableOrUnknown(data['operation']!, _operationMeta));
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('idempotency_key')) {
      context.handle(
          _idempotencyKeyMeta,
          idempotencyKey.isAcceptableOrUnknown(
              data['idempotency_key']!, _idempotencyKeyMeta));
    } else if (isInserting) {
      context.missing(_idempotencyKeyMeta);
    }
    if (data.containsKey('target_version')) {
      context.handle(
          _targetVersionMeta,
          targetVersion.isAcceptableOrUnknown(
              data['target_version']!, _targetVersionMeta));
    }
    if (data.containsKey('payload')) {
      context.handle(_payloadMeta,
          payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('retry_count')) {
      context.handle(
          _retryCountMeta,
          retryCount.isAcceptableOrUnknown(
              data['retry_count']!, _retryCountMeta));
    }
    if (data.containsKey('last_error')) {
      context.handle(_lastErrorMeta,
          lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditSyncQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditSyncQueueData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      auditId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}audit_id'])!,
      sectionKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}section_key']),
      operation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}operation'])!,
      idempotencyKey: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}idempotency_key'])!,
      targetVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}target_version'])!,
      payload: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      retryCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}retry_count'])!,
      lastError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_error']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $AuditSyncQueueTable createAlias(String alias) {
    return $AuditSyncQueueTable(attachedDatabase, alias);
  }
}

class AuditSyncQueueData extends DataClass
    implements Insertable<AuditSyncQueueData> {
  final int id;
  final String auditId;
  final String? sectionKey;
  final String operation;
  final String idempotencyKey;
  final int targetVersion;
  final String? payload;
  final String status;
  final int retryCount;
  final String? lastError;
  final DateTime createdAt;
  final DateTime updatedAt;
  const AuditSyncQueueData(
      {required this.id,
      required this.auditId,
      this.sectionKey,
      required this.operation,
      required this.idempotencyKey,
      required this.targetVersion,
      this.payload,
      required this.status,
      required this.retryCount,
      this.lastError,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['audit_id'] = Variable<String>(auditId);
    if (!nullToAbsent || sectionKey != null) {
      map['section_key'] = Variable<String>(sectionKey);
    }
    map['operation'] = Variable<String>(operation);
    map['idempotency_key'] = Variable<String>(idempotencyKey);
    map['target_version'] = Variable<int>(targetVersion);
    if (!nullToAbsent || payload != null) {
      map['payload'] = Variable<String>(payload);
    }
    map['status'] = Variable<String>(status);
    map['retry_count'] = Variable<int>(retryCount);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AuditSyncQueueCompanion toCompanion(bool nullToAbsent) {
    return AuditSyncQueueCompanion(
      id: Value(id),
      auditId: Value(auditId),
      sectionKey: sectionKey == null && nullToAbsent
          ? const Value.absent()
          : Value(sectionKey),
      operation: Value(operation),
      idempotencyKey: Value(idempotencyKey),
      targetVersion: Value(targetVersion),
      payload: payload == null && nullToAbsent
          ? const Value.absent()
          : Value(payload),
      status: Value(status),
      retryCount: Value(retryCount),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory AuditSyncQueueData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditSyncQueueData(
      id: serializer.fromJson<int>(json['id']),
      auditId: serializer.fromJson<String>(json['auditId']),
      sectionKey: serializer.fromJson<String?>(json['sectionKey']),
      operation: serializer.fromJson<String>(json['operation']),
      idempotencyKey: serializer.fromJson<String>(json['idempotencyKey']),
      targetVersion: serializer.fromJson<int>(json['targetVersion']),
      payload: serializer.fromJson<String?>(json['payload']),
      status: serializer.fromJson<String>(json['status']),
      retryCount: serializer.fromJson<int>(json['retryCount']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'auditId': serializer.toJson<String>(auditId),
      'sectionKey': serializer.toJson<String?>(sectionKey),
      'operation': serializer.toJson<String>(operation),
      'idempotencyKey': serializer.toJson<String>(idempotencyKey),
      'targetVersion': serializer.toJson<int>(targetVersion),
      'payload': serializer.toJson<String?>(payload),
      'status': serializer.toJson<String>(status),
      'retryCount': serializer.toJson<int>(retryCount),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AuditSyncQueueData copyWith(
          {int? id,
          String? auditId,
          Value<String?> sectionKey = const Value.absent(),
          String? operation,
          String? idempotencyKey,
          int? targetVersion,
          Value<String?> payload = const Value.absent(),
          String? status,
          int? retryCount,
          Value<String?> lastError = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      AuditSyncQueueData(
        id: id ?? this.id,
        auditId: auditId ?? this.auditId,
        sectionKey: sectionKey.present ? sectionKey.value : this.sectionKey,
        operation: operation ?? this.operation,
        idempotencyKey: idempotencyKey ?? this.idempotencyKey,
        targetVersion: targetVersion ?? this.targetVersion,
        payload: payload.present ? payload.value : this.payload,
        status: status ?? this.status,
        retryCount: retryCount ?? this.retryCount,
        lastError: lastError.present ? lastError.value : this.lastError,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  AuditSyncQueueData copyWithCompanion(AuditSyncQueueCompanion data) {
    return AuditSyncQueueData(
      id: data.id.present ? data.id.value : this.id,
      auditId: data.auditId.present ? data.auditId.value : this.auditId,
      sectionKey:
          data.sectionKey.present ? data.sectionKey.value : this.sectionKey,
      operation: data.operation.present ? data.operation.value : this.operation,
      idempotencyKey: data.idempotencyKey.present
          ? data.idempotencyKey.value
          : this.idempotencyKey,
      targetVersion: data.targetVersion.present
          ? data.targetVersion.value
          : this.targetVersion,
      payload: data.payload.present ? data.payload.value : this.payload,
      status: data.status.present ? data.status.value : this.status,
      retryCount:
          data.retryCount.present ? data.retryCount.value : this.retryCount,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditSyncQueueData(')
          ..write('id: $id, ')
          ..write('auditId: $auditId, ')
          ..write('sectionKey: $sectionKey, ')
          ..write('operation: $operation, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('targetVersion: $targetVersion, ')
          ..write('payload: $payload, ')
          ..write('status: $status, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      auditId,
      sectionKey,
      operation,
      idempotencyKey,
      targetVersion,
      payload,
      status,
      retryCount,
      lastError,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditSyncQueueData &&
          other.id == this.id &&
          other.auditId == this.auditId &&
          other.sectionKey == this.sectionKey &&
          other.operation == this.operation &&
          other.idempotencyKey == this.idempotencyKey &&
          other.targetVersion == this.targetVersion &&
          other.payload == this.payload &&
          other.status == this.status &&
          other.retryCount == this.retryCount &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AuditSyncQueueCompanion extends UpdateCompanion<AuditSyncQueueData> {
  final Value<int> id;
  final Value<String> auditId;
  final Value<String?> sectionKey;
  final Value<String> operation;
  final Value<String> idempotencyKey;
  final Value<int> targetVersion;
  final Value<String?> payload;
  final Value<String> status;
  final Value<int> retryCount;
  final Value<String?> lastError;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const AuditSyncQueueCompanion({
    this.id = const Value.absent(),
    this.auditId = const Value.absent(),
    this.sectionKey = const Value.absent(),
    this.operation = const Value.absent(),
    this.idempotencyKey = const Value.absent(),
    this.targetVersion = const Value.absent(),
    this.payload = const Value.absent(),
    this.status = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  AuditSyncQueueCompanion.insert({
    this.id = const Value.absent(),
    required String auditId,
    this.sectionKey = const Value.absent(),
    required String operation,
    required String idempotencyKey,
    this.targetVersion = const Value.absent(),
    this.payload = const Value.absent(),
    this.status = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  })  : auditId = Value(auditId),
        operation = Value(operation),
        idempotencyKey = Value(idempotencyKey),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<AuditSyncQueueData> custom({
    Expression<int>? id,
    Expression<String>? auditId,
    Expression<String>? sectionKey,
    Expression<String>? operation,
    Expression<String>? idempotencyKey,
    Expression<int>? targetVersion,
    Expression<String>? payload,
    Expression<String>? status,
    Expression<int>? retryCount,
    Expression<String>? lastError,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (auditId != null) 'audit_id': auditId,
      if (sectionKey != null) 'section_key': sectionKey,
      if (operation != null) 'operation': operation,
      if (idempotencyKey != null) 'idempotency_key': idempotencyKey,
      if (targetVersion != null) 'target_version': targetVersion,
      if (payload != null) 'payload': payload,
      if (status != null) 'status': status,
      if (retryCount != null) 'retry_count': retryCount,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  AuditSyncQueueCompanion copyWith(
      {Value<int>? id,
      Value<String>? auditId,
      Value<String?>? sectionKey,
      Value<String>? operation,
      Value<String>? idempotencyKey,
      Value<int>? targetVersion,
      Value<String?>? payload,
      Value<String>? status,
      Value<int>? retryCount,
      Value<String?>? lastError,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return AuditSyncQueueCompanion(
      id: id ?? this.id,
      auditId: auditId ?? this.auditId,
      sectionKey: sectionKey ?? this.sectionKey,
      operation: operation ?? this.operation,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      targetVersion: targetVersion ?? this.targetVersion,
      payload: payload ?? this.payload,
      status: status ?? this.status,
      retryCount: retryCount ?? this.retryCount,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (auditId.present) {
      map['audit_id'] = Variable<String>(auditId.value);
    }
    if (sectionKey.present) {
      map['section_key'] = Variable<String>(sectionKey.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (idempotencyKey.present) {
      map['idempotency_key'] = Variable<String>(idempotencyKey.value);
    }
    if (targetVersion.present) {
      map['target_version'] = Variable<int>(targetVersion.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditSyncQueueCompanion(')
          ..write('id: $id, ')
          ..write('auditId: $auditId, ')
          ..write('sectionKey: $sectionKey, ')
          ..write('operation: $operation, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('targetVersion: $targetVersion, ')
          ..write('payload: $payload, ')
          ..write('status: $status, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $AuditFilesTable extends AuditFiles
    with TableInfo<$AuditFilesTable, AuditFile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditFilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _auditIdMeta =
      const VerificationMeta('auditId');
  @override
  late final GeneratedColumn<String> auditId = GeneratedColumn<String>(
      'audit_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sectionKeyMeta =
      const VerificationMeta('sectionKey');
  @override
  late final GeneratedColumn<String> sectionKey = GeneratedColumn<String>(
      'section_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _roleOrKeyMeta =
      const VerificationMeta('roleOrKey');
  @override
  late final GeneratedColumn<String> roleOrKey = GeneratedColumn<String>(
      'role_or_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _localPathMeta =
      const VerificationMeta('localPath');
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
      'local_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _remoteUrlMeta =
      const VerificationMeta('remoteUrl');
  @override
  late final GeneratedColumn<String> remoteUrl = GeneratedColumn<String>(
      'remote_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _uploadStatusMeta =
      const VerificationMeta('uploadStatus');
  @override
  late final GeneratedColumn<String> uploadStatus = GeneratedColumn<String>(
      'upload_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _uploadedAtMeta =
      const VerificationMeta('uploadedAt');
  @override
  late final GeneratedColumn<DateTime> uploadedAt = GeneratedColumn<DateTime>(
      'uploaded_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        auditId,
        sectionKey,
        roleOrKey,
        localPath,
        remoteUrl,
        uploadStatus,
        uploadedAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_files';
  @override
  VerificationContext validateIntegrity(Insertable<AuditFile> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('audit_id')) {
      context.handle(_auditIdMeta,
          auditId.isAcceptableOrUnknown(data['audit_id']!, _auditIdMeta));
    } else if (isInserting) {
      context.missing(_auditIdMeta);
    }
    if (data.containsKey('section_key')) {
      context.handle(
          _sectionKeyMeta,
          sectionKey.isAcceptableOrUnknown(
              data['section_key']!, _sectionKeyMeta));
    } else if (isInserting) {
      context.missing(_sectionKeyMeta);
    }
    if (data.containsKey('role_or_key')) {
      context.handle(
          _roleOrKeyMeta,
          roleOrKey.isAcceptableOrUnknown(
              data['role_or_key']!, _roleOrKeyMeta));
    } else if (isInserting) {
      context.missing(_roleOrKeyMeta);
    }
    if (data.containsKey('local_path')) {
      context.handle(_localPathMeta,
          localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta));
    } else if (isInserting) {
      context.missing(_localPathMeta);
    }
    if (data.containsKey('remote_url')) {
      context.handle(_remoteUrlMeta,
          remoteUrl.isAcceptableOrUnknown(data['remote_url']!, _remoteUrlMeta));
    }
    if (data.containsKey('upload_status')) {
      context.handle(
          _uploadStatusMeta,
          uploadStatus.isAcceptableOrUnknown(
              data['upload_status']!, _uploadStatusMeta));
    }
    if (data.containsKey('uploaded_at')) {
      context.handle(
          _uploadedAtMeta,
          uploadedAt.isAcceptableOrUnknown(
              data['uploaded_at']!, _uploadedAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditFile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditFile(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      auditId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}audit_id'])!,
      sectionKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}section_key'])!,
      roleOrKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}role_or_key'])!,
      localPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_path'])!,
      remoteUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}remote_url']),
      uploadStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}upload_status'])!,
      uploadedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}uploaded_at']),
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $AuditFilesTable createAlias(String alias) {
    return $AuditFilesTable(attachedDatabase, alias);
  }
}

class AuditFile extends DataClass implements Insertable<AuditFile> {
  final int id;
  final String auditId;
  final String sectionKey;
  final String roleOrKey;
  final String localPath;
  final String? remoteUrl;
  final String uploadStatus;
  final DateTime? uploadedAt;
  final DateTime updatedAt;
  const AuditFile(
      {required this.id,
      required this.auditId,
      required this.sectionKey,
      required this.roleOrKey,
      required this.localPath,
      this.remoteUrl,
      required this.uploadStatus,
      this.uploadedAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['audit_id'] = Variable<String>(auditId);
    map['section_key'] = Variable<String>(sectionKey);
    map['role_or_key'] = Variable<String>(roleOrKey);
    map['local_path'] = Variable<String>(localPath);
    if (!nullToAbsent || remoteUrl != null) {
      map['remote_url'] = Variable<String>(remoteUrl);
    }
    map['upload_status'] = Variable<String>(uploadStatus);
    if (!nullToAbsent || uploadedAt != null) {
      map['uploaded_at'] = Variable<DateTime>(uploadedAt);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AuditFilesCompanion toCompanion(bool nullToAbsent) {
    return AuditFilesCompanion(
      id: Value(id),
      auditId: Value(auditId),
      sectionKey: Value(sectionKey),
      roleOrKey: Value(roleOrKey),
      localPath: Value(localPath),
      remoteUrl: remoteUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteUrl),
      uploadStatus: Value(uploadStatus),
      uploadedAt: uploadedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(uploadedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory AuditFile.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditFile(
      id: serializer.fromJson<int>(json['id']),
      auditId: serializer.fromJson<String>(json['auditId']),
      sectionKey: serializer.fromJson<String>(json['sectionKey']),
      roleOrKey: serializer.fromJson<String>(json['roleOrKey']),
      localPath: serializer.fromJson<String>(json['localPath']),
      remoteUrl: serializer.fromJson<String?>(json['remoteUrl']),
      uploadStatus: serializer.fromJson<String>(json['uploadStatus']),
      uploadedAt: serializer.fromJson<DateTime?>(json['uploadedAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'auditId': serializer.toJson<String>(auditId),
      'sectionKey': serializer.toJson<String>(sectionKey),
      'roleOrKey': serializer.toJson<String>(roleOrKey),
      'localPath': serializer.toJson<String>(localPath),
      'remoteUrl': serializer.toJson<String?>(remoteUrl),
      'uploadStatus': serializer.toJson<String>(uploadStatus),
      'uploadedAt': serializer.toJson<DateTime?>(uploadedAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AuditFile copyWith(
          {int? id,
          String? auditId,
          String? sectionKey,
          String? roleOrKey,
          String? localPath,
          Value<String?> remoteUrl = const Value.absent(),
          String? uploadStatus,
          Value<DateTime?> uploadedAt = const Value.absent(),
          DateTime? updatedAt}) =>
      AuditFile(
        id: id ?? this.id,
        auditId: auditId ?? this.auditId,
        sectionKey: sectionKey ?? this.sectionKey,
        roleOrKey: roleOrKey ?? this.roleOrKey,
        localPath: localPath ?? this.localPath,
        remoteUrl: remoteUrl.present ? remoteUrl.value : this.remoteUrl,
        uploadStatus: uploadStatus ?? this.uploadStatus,
        uploadedAt: uploadedAt.present ? uploadedAt.value : this.uploadedAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  AuditFile copyWithCompanion(AuditFilesCompanion data) {
    return AuditFile(
      id: data.id.present ? data.id.value : this.id,
      auditId: data.auditId.present ? data.auditId.value : this.auditId,
      sectionKey:
          data.sectionKey.present ? data.sectionKey.value : this.sectionKey,
      roleOrKey: data.roleOrKey.present ? data.roleOrKey.value : this.roleOrKey,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      remoteUrl: data.remoteUrl.present ? data.remoteUrl.value : this.remoteUrl,
      uploadStatus: data.uploadStatus.present
          ? data.uploadStatus.value
          : this.uploadStatus,
      uploadedAt:
          data.uploadedAt.present ? data.uploadedAt.value : this.uploadedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditFile(')
          ..write('id: $id, ')
          ..write('auditId: $auditId, ')
          ..write('sectionKey: $sectionKey, ')
          ..write('roleOrKey: $roleOrKey, ')
          ..write('localPath: $localPath, ')
          ..write('remoteUrl: $remoteUrl, ')
          ..write('uploadStatus: $uploadStatus, ')
          ..write('uploadedAt: $uploadedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, auditId, sectionKey, roleOrKey, localPath,
      remoteUrl, uploadStatus, uploadedAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditFile &&
          other.id == this.id &&
          other.auditId == this.auditId &&
          other.sectionKey == this.sectionKey &&
          other.roleOrKey == this.roleOrKey &&
          other.localPath == this.localPath &&
          other.remoteUrl == this.remoteUrl &&
          other.uploadStatus == this.uploadStatus &&
          other.uploadedAt == this.uploadedAt &&
          other.updatedAt == this.updatedAt);
}

class AuditFilesCompanion extends UpdateCompanion<AuditFile> {
  final Value<int> id;
  final Value<String> auditId;
  final Value<String> sectionKey;
  final Value<String> roleOrKey;
  final Value<String> localPath;
  final Value<String?> remoteUrl;
  final Value<String> uploadStatus;
  final Value<DateTime?> uploadedAt;
  final Value<DateTime> updatedAt;
  const AuditFilesCompanion({
    this.id = const Value.absent(),
    this.auditId = const Value.absent(),
    this.sectionKey = const Value.absent(),
    this.roleOrKey = const Value.absent(),
    this.localPath = const Value.absent(),
    this.remoteUrl = const Value.absent(),
    this.uploadStatus = const Value.absent(),
    this.uploadedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  AuditFilesCompanion.insert({
    this.id = const Value.absent(),
    required String auditId,
    required String sectionKey,
    required String roleOrKey,
    required String localPath,
    this.remoteUrl = const Value.absent(),
    this.uploadStatus = const Value.absent(),
    this.uploadedAt = const Value.absent(),
    required DateTime updatedAt,
  })  : auditId = Value(auditId),
        sectionKey = Value(sectionKey),
        roleOrKey = Value(roleOrKey),
        localPath = Value(localPath),
        updatedAt = Value(updatedAt);
  static Insertable<AuditFile> custom({
    Expression<int>? id,
    Expression<String>? auditId,
    Expression<String>? sectionKey,
    Expression<String>? roleOrKey,
    Expression<String>? localPath,
    Expression<String>? remoteUrl,
    Expression<String>? uploadStatus,
    Expression<DateTime>? uploadedAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (auditId != null) 'audit_id': auditId,
      if (sectionKey != null) 'section_key': sectionKey,
      if (roleOrKey != null) 'role_or_key': roleOrKey,
      if (localPath != null) 'local_path': localPath,
      if (remoteUrl != null) 'remote_url': remoteUrl,
      if (uploadStatus != null) 'upload_status': uploadStatus,
      if (uploadedAt != null) 'uploaded_at': uploadedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  AuditFilesCompanion copyWith(
      {Value<int>? id,
      Value<String>? auditId,
      Value<String>? sectionKey,
      Value<String>? roleOrKey,
      Value<String>? localPath,
      Value<String?>? remoteUrl,
      Value<String>? uploadStatus,
      Value<DateTime?>? uploadedAt,
      Value<DateTime>? updatedAt}) {
    return AuditFilesCompanion(
      id: id ?? this.id,
      auditId: auditId ?? this.auditId,
      sectionKey: sectionKey ?? this.sectionKey,
      roleOrKey: roleOrKey ?? this.roleOrKey,
      localPath: localPath ?? this.localPath,
      remoteUrl: remoteUrl ?? this.remoteUrl,
      uploadStatus: uploadStatus ?? this.uploadStatus,
      uploadedAt: uploadedAt ?? this.uploadedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (auditId.present) {
      map['audit_id'] = Variable<String>(auditId.value);
    }
    if (sectionKey.present) {
      map['section_key'] = Variable<String>(sectionKey.value);
    }
    if (roleOrKey.present) {
      map['role_or_key'] = Variable<String>(roleOrKey.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (remoteUrl.present) {
      map['remote_url'] = Variable<String>(remoteUrl.value);
    }
    if (uploadStatus.present) {
      map['upload_status'] = Variable<String>(uploadStatus.value);
    }
    if (uploadedAt.present) {
      map['uploaded_at'] = Variable<DateTime>(uploadedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditFilesCompanion(')
          ..write('id: $id, ')
          ..write('auditId: $auditId, ')
          ..write('sectionKey: $sectionKey, ')
          ..write('roleOrKey: $roleOrKey, ')
          ..write('localPath: $localPath, ')
          ..write('remoteUrl: $remoteUrl, ')
          ..write('uploadStatus: $uploadStatus, ')
          ..write('uploadedAt: $uploadedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$LocalDatabase extends GeneratedDatabase {
  _$LocalDatabase(QueryExecutor e) : super(e);
  $LocalDatabaseManager get managers => $LocalDatabaseManager(this);
  late final $AuditDraftsTable auditDrafts = $AuditDraftsTable(this);
  late final $AuditSectionsTable auditSections = $AuditSectionsTable(this);
  late final $AuditSyncQueueTable auditSyncQueue = $AuditSyncQueueTable(this);
  late final $AuditFilesTable auditFiles = $AuditFilesTable(this);
  late final AuditDraftDao auditDraftDao = AuditDraftDao(this as LocalDatabase);
  late final AuditSectionDao auditSectionDao =
      AuditSectionDao(this as LocalDatabase);
  late final AuditSyncDao auditSyncDao = AuditSyncDao(this as LocalDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [auditDrafts, auditSections, auditSyncQueue, auditFiles];
}

typedef $$AuditDraftsTableCreateCompanionBuilder = AuditDraftsCompanion
    Function({
  required String auditId,
  Value<String?> serverId,
  Value<String> siteId,
  Value<String> projectName,
  Value<String> auditType,
  Value<String> ward,
  Value<String> status,
  Value<String> syncStatus,
  Value<bool> isSample,
  Value<int> saveCount,
  Value<int> localVersion,
  Value<int?> serverVersion,
  Value<int> completedSections,
  Value<int> progressPercent,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> lastSyncedAt,
  Value<DateTime?> serverUpdatedAt,
  Value<int> rowid,
});
typedef $$AuditDraftsTableUpdateCompanionBuilder = AuditDraftsCompanion
    Function({
  Value<String> auditId,
  Value<String?> serverId,
  Value<String> siteId,
  Value<String> projectName,
  Value<String> auditType,
  Value<String> ward,
  Value<String> status,
  Value<String> syncStatus,
  Value<bool> isSample,
  Value<int> saveCount,
  Value<int> localVersion,
  Value<int?> serverVersion,
  Value<int> completedSections,
  Value<int> progressPercent,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> lastSyncedAt,
  Value<DateTime?> serverUpdatedAt,
  Value<int> rowid,
});

class $$AuditDraftsTableFilterComposer
    extends Composer<_$LocalDatabase, $AuditDraftsTable> {
  $$AuditDraftsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get auditId => $composableBuilder(
      column: $table.auditId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get serverId => $composableBuilder(
      column: $table.serverId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get siteId => $composableBuilder(
      column: $table.siteId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get projectName => $composableBuilder(
      column: $table.projectName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get auditType => $composableBuilder(
      column: $table.auditType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get ward => $composableBuilder(
      column: $table.ward, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isSample => $composableBuilder(
      column: $table.isSample, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get saveCount => $composableBuilder(
      column: $table.saveCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get localVersion => $composableBuilder(
      column: $table.localVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get completedSections => $composableBuilder(
      column: $table.completedSections,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get progressPercent => $composableBuilder(
      column: $table.progressPercent,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get serverUpdatedAt => $composableBuilder(
      column: $table.serverUpdatedAt,
      builder: (column) => ColumnFilters(column));
}

class $$AuditDraftsTableOrderingComposer
    extends Composer<_$LocalDatabase, $AuditDraftsTable> {
  $$AuditDraftsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get auditId => $composableBuilder(
      column: $table.auditId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get serverId => $composableBuilder(
      column: $table.serverId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get siteId => $composableBuilder(
      column: $table.siteId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get projectName => $composableBuilder(
      column: $table.projectName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get auditType => $composableBuilder(
      column: $table.auditType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ward => $composableBuilder(
      column: $table.ward, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isSample => $composableBuilder(
      column: $table.isSample, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get saveCount => $composableBuilder(
      column: $table.saveCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get localVersion => $composableBuilder(
      column: $table.localVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get completedSections => $composableBuilder(
      column: $table.completedSections,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get progressPercent => $composableBuilder(
      column: $table.progressPercent,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get serverUpdatedAt => $composableBuilder(
      column: $table.serverUpdatedAt,
      builder: (column) => ColumnOrderings(column));
}

class $$AuditDraftsTableAnnotationComposer
    extends Composer<_$LocalDatabase, $AuditDraftsTable> {
  $$AuditDraftsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get auditId =>
      $composableBuilder(column: $table.auditId, builder: (column) => column);

  GeneratedColumn<String> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get siteId =>
      $composableBuilder(column: $table.siteId, builder: (column) => column);

  GeneratedColumn<String> get projectName => $composableBuilder(
      column: $table.projectName, builder: (column) => column);

  GeneratedColumn<String> get auditType =>
      $composableBuilder(column: $table.auditType, builder: (column) => column);

  GeneratedColumn<String> get ward =>
      $composableBuilder(column: $table.ward, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<bool> get isSample =>
      $composableBuilder(column: $table.isSample, builder: (column) => column);

  GeneratedColumn<int> get saveCount =>
      $composableBuilder(column: $table.saveCount, builder: (column) => column);

  GeneratedColumn<int> get localVersion => $composableBuilder(
      column: $table.localVersion, builder: (column) => column);

  GeneratedColumn<int> get serverVersion => $composableBuilder(
      column: $table.serverVersion, builder: (column) => column);

  GeneratedColumn<int> get completedSections => $composableBuilder(
      column: $table.completedSections, builder: (column) => column);

  GeneratedColumn<int> get progressPercent => $composableBuilder(
      column: $table.progressPercent, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get serverUpdatedAt => $composableBuilder(
      column: $table.serverUpdatedAt, builder: (column) => column);
}

class $$AuditDraftsTableTableManager extends RootTableManager<
    _$LocalDatabase,
    $AuditDraftsTable,
    AuditDraft,
    $$AuditDraftsTableFilterComposer,
    $$AuditDraftsTableOrderingComposer,
    $$AuditDraftsTableAnnotationComposer,
    $$AuditDraftsTableCreateCompanionBuilder,
    $$AuditDraftsTableUpdateCompanionBuilder,
    (
      AuditDraft,
      BaseReferences<_$LocalDatabase, $AuditDraftsTable, AuditDraft>
    ),
    AuditDraft,
    PrefetchHooks Function()> {
  $$AuditDraftsTableTableManager(_$LocalDatabase db, $AuditDraftsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditDraftsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditDraftsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditDraftsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> auditId = const Value.absent(),
            Value<String?> serverId = const Value.absent(),
            Value<String> siteId = const Value.absent(),
            Value<String> projectName = const Value.absent(),
            Value<String> auditType = const Value.absent(),
            Value<String> ward = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<bool> isSample = const Value.absent(),
            Value<int> saveCount = const Value.absent(),
            Value<int> localVersion = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<int> completedSections = const Value.absent(),
            Value<int> progressPercent = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<DateTime?> serverUpdatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AuditDraftsCompanion(
            auditId: auditId,
            serverId: serverId,
            siteId: siteId,
            projectName: projectName,
            auditType: auditType,
            ward: ward,
            status: status,
            syncStatus: syncStatus,
            isSample: isSample,
            saveCount: saveCount,
            localVersion: localVersion,
            serverVersion: serverVersion,
            completedSections: completedSections,
            progressPercent: progressPercent,
            createdAt: createdAt,
            updatedAt: updatedAt,
            lastSyncedAt: lastSyncedAt,
            serverUpdatedAt: serverUpdatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String auditId,
            Value<String?> serverId = const Value.absent(),
            Value<String> siteId = const Value.absent(),
            Value<String> projectName = const Value.absent(),
            Value<String> auditType = const Value.absent(),
            Value<String> ward = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<bool> isSample = const Value.absent(),
            Value<int> saveCount = const Value.absent(),
            Value<int> localVersion = const Value.absent(),
            Value<int?> serverVersion = const Value.absent(),
            Value<int> completedSections = const Value.absent(),
            Value<int> progressPercent = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<DateTime?> serverUpdatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AuditDraftsCompanion.insert(
            auditId: auditId,
            serverId: serverId,
            siteId: siteId,
            projectName: projectName,
            auditType: auditType,
            ward: ward,
            status: status,
            syncStatus: syncStatus,
            isSample: isSample,
            saveCount: saveCount,
            localVersion: localVersion,
            serverVersion: serverVersion,
            completedSections: completedSections,
            progressPercent: progressPercent,
            createdAt: createdAt,
            updatedAt: updatedAt,
            lastSyncedAt: lastSyncedAt,
            serverUpdatedAt: serverUpdatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AuditDraftsTableProcessedTableManager = ProcessedTableManager<
    _$LocalDatabase,
    $AuditDraftsTable,
    AuditDraft,
    $$AuditDraftsTableFilterComposer,
    $$AuditDraftsTableOrderingComposer,
    $$AuditDraftsTableAnnotationComposer,
    $$AuditDraftsTableCreateCompanionBuilder,
    $$AuditDraftsTableUpdateCompanionBuilder,
    (
      AuditDraft,
      BaseReferences<_$LocalDatabase, $AuditDraftsTable, AuditDraft>
    ),
    AuditDraft,
    PrefetchHooks Function()>;
typedef $$AuditSectionsTableCreateCompanionBuilder = AuditSectionsCompanion
    Function({
  required String auditId,
  required String sectionKey,
  required String sectionData,
  Value<bool> isCompleted,
  Value<String> syncStatus,
  Value<int> localVersion,
  Value<int> syncedVersion,
  Value<DateTime?> serverUpdatedAt,
  required DateTime updatedAt,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});
typedef $$AuditSectionsTableUpdateCompanionBuilder = AuditSectionsCompanion
    Function({
  Value<String> auditId,
  Value<String> sectionKey,
  Value<String> sectionData,
  Value<bool> isCompleted,
  Value<String> syncStatus,
  Value<int> localVersion,
  Value<int> syncedVersion,
  Value<DateTime?> serverUpdatedAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});

class $$AuditSectionsTableFilterComposer
    extends Composer<_$LocalDatabase, $AuditSectionsTable> {
  $$AuditSectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get auditId => $composableBuilder(
      column: $table.auditId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sectionKey => $composableBuilder(
      column: $table.sectionKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sectionData => $composableBuilder(
      column: $table.sectionData, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get localVersion => $composableBuilder(
      column: $table.localVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get syncedVersion => $composableBuilder(
      column: $table.syncedVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get serverUpdatedAt => $composableBuilder(
      column: $table.serverUpdatedAt,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));
}

class $$AuditSectionsTableOrderingComposer
    extends Composer<_$LocalDatabase, $AuditSectionsTable> {
  $$AuditSectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get auditId => $composableBuilder(
      column: $table.auditId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sectionKey => $composableBuilder(
      column: $table.sectionKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sectionData => $composableBuilder(
      column: $table.sectionData, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get localVersion => $composableBuilder(
      column: $table.localVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get syncedVersion => $composableBuilder(
      column: $table.syncedVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get serverUpdatedAt => $composableBuilder(
      column: $table.serverUpdatedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));
}

class $$AuditSectionsTableAnnotationComposer
    extends Composer<_$LocalDatabase, $AuditSectionsTable> {
  $$AuditSectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get auditId =>
      $composableBuilder(column: $table.auditId, builder: (column) => column);

  GeneratedColumn<String> get sectionKey => $composableBuilder(
      column: $table.sectionKey, builder: (column) => column);

  GeneratedColumn<String> get sectionData => $composableBuilder(
      column: $table.sectionData, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<int> get localVersion => $composableBuilder(
      column: $table.localVersion, builder: (column) => column);

  GeneratedColumn<int> get syncedVersion => $composableBuilder(
      column: $table.syncedVersion, builder: (column) => column);

  GeneratedColumn<DateTime> get serverUpdatedAt => $composableBuilder(
      column: $table.serverUpdatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);
}

class $$AuditSectionsTableTableManager extends RootTableManager<
    _$LocalDatabase,
    $AuditSectionsTable,
    AuditSection,
    $$AuditSectionsTableFilterComposer,
    $$AuditSectionsTableOrderingComposer,
    $$AuditSectionsTableAnnotationComposer,
    $$AuditSectionsTableCreateCompanionBuilder,
    $$AuditSectionsTableUpdateCompanionBuilder,
    (
      AuditSection,
      BaseReferences<_$LocalDatabase, $AuditSectionsTable, AuditSection>
    ),
    AuditSection,
    PrefetchHooks Function()> {
  $$AuditSectionsTableTableManager(
      _$LocalDatabase db, $AuditSectionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditSectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditSectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditSectionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> auditId = const Value.absent(),
            Value<String> sectionKey = const Value.absent(),
            Value<String> sectionData = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<int> localVersion = const Value.absent(),
            Value<int> syncedVersion = const Value.absent(),
            Value<DateTime?> serverUpdatedAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AuditSectionsCompanion(
            auditId: auditId,
            sectionKey: sectionKey,
            sectionData: sectionData,
            isCompleted: isCompleted,
            syncStatus: syncStatus,
            localVersion: localVersion,
            syncedVersion: syncedVersion,
            serverUpdatedAt: serverUpdatedAt,
            updatedAt: updatedAt,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String auditId,
            required String sectionKey,
            required String sectionData,
            Value<bool> isCompleted = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<int> localVersion = const Value.absent(),
            Value<int> syncedVersion = const Value.absent(),
            Value<DateTime?> serverUpdatedAt = const Value.absent(),
            required DateTime updatedAt,
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AuditSectionsCompanion.insert(
            auditId: auditId,
            sectionKey: sectionKey,
            sectionData: sectionData,
            isCompleted: isCompleted,
            syncStatus: syncStatus,
            localVersion: localVersion,
            syncedVersion: syncedVersion,
            serverUpdatedAt: serverUpdatedAt,
            updatedAt: updatedAt,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AuditSectionsTableProcessedTableManager = ProcessedTableManager<
    _$LocalDatabase,
    $AuditSectionsTable,
    AuditSection,
    $$AuditSectionsTableFilterComposer,
    $$AuditSectionsTableOrderingComposer,
    $$AuditSectionsTableAnnotationComposer,
    $$AuditSectionsTableCreateCompanionBuilder,
    $$AuditSectionsTableUpdateCompanionBuilder,
    (
      AuditSection,
      BaseReferences<_$LocalDatabase, $AuditSectionsTable, AuditSection>
    ),
    AuditSection,
    PrefetchHooks Function()>;
typedef $$AuditSyncQueueTableCreateCompanionBuilder = AuditSyncQueueCompanion
    Function({
  Value<int> id,
  required String auditId,
  Value<String?> sectionKey,
  required String operation,
  required String idempotencyKey,
  Value<int> targetVersion,
  Value<String?> payload,
  Value<String> status,
  Value<int> retryCount,
  Value<String?> lastError,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$AuditSyncQueueTableUpdateCompanionBuilder = AuditSyncQueueCompanion
    Function({
  Value<int> id,
  Value<String> auditId,
  Value<String?> sectionKey,
  Value<String> operation,
  Value<String> idempotencyKey,
  Value<int> targetVersion,
  Value<String?> payload,
  Value<String> status,
  Value<int> retryCount,
  Value<String?> lastError,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

class $$AuditSyncQueueTableFilterComposer
    extends Composer<_$LocalDatabase, $AuditSyncQueueTable> {
  $$AuditSyncQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get auditId => $composableBuilder(
      column: $table.auditId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sectionKey => $composableBuilder(
      column: $table.sectionKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get operation => $composableBuilder(
      column: $table.operation, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get targetVersion => $composableBuilder(
      column: $table.targetVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payload => $composableBuilder(
      column: $table.payload, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get retryCount => $composableBuilder(
      column: $table.retryCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$AuditSyncQueueTableOrderingComposer
    extends Composer<_$LocalDatabase, $AuditSyncQueueTable> {
  $$AuditSyncQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get auditId => $composableBuilder(
      column: $table.auditId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sectionKey => $composableBuilder(
      column: $table.sectionKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get operation => $composableBuilder(
      column: $table.operation, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get targetVersion => $composableBuilder(
      column: $table.targetVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payload => $composableBuilder(
      column: $table.payload, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get retryCount => $composableBuilder(
      column: $table.retryCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$AuditSyncQueueTableAnnotationComposer
    extends Composer<_$LocalDatabase, $AuditSyncQueueTable> {
  $$AuditSyncQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get auditId =>
      $composableBuilder(column: $table.auditId, builder: (column) => column);

  GeneratedColumn<String> get sectionKey => $composableBuilder(
      column: $table.sectionKey, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey, builder: (column) => column);

  GeneratedColumn<int> get targetVersion => $composableBuilder(
      column: $table.targetVersion, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get retryCount => $composableBuilder(
      column: $table.retryCount, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AuditSyncQueueTableTableManager extends RootTableManager<
    _$LocalDatabase,
    $AuditSyncQueueTable,
    AuditSyncQueueData,
    $$AuditSyncQueueTableFilterComposer,
    $$AuditSyncQueueTableOrderingComposer,
    $$AuditSyncQueueTableAnnotationComposer,
    $$AuditSyncQueueTableCreateCompanionBuilder,
    $$AuditSyncQueueTableUpdateCompanionBuilder,
    (
      AuditSyncQueueData,
      BaseReferences<_$LocalDatabase, $AuditSyncQueueTable, AuditSyncQueueData>
    ),
    AuditSyncQueueData,
    PrefetchHooks Function()> {
  $$AuditSyncQueueTableTableManager(
      _$LocalDatabase db, $AuditSyncQueueTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditSyncQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditSyncQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditSyncQueueTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> auditId = const Value.absent(),
            Value<String?> sectionKey = const Value.absent(),
            Value<String> operation = const Value.absent(),
            Value<String> idempotencyKey = const Value.absent(),
            Value<int> targetVersion = const Value.absent(),
            Value<String?> payload = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> retryCount = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              AuditSyncQueueCompanion(
            id: id,
            auditId: auditId,
            sectionKey: sectionKey,
            operation: operation,
            idempotencyKey: idempotencyKey,
            targetVersion: targetVersion,
            payload: payload,
            status: status,
            retryCount: retryCount,
            lastError: lastError,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String auditId,
            Value<String?> sectionKey = const Value.absent(),
            required String operation,
            required String idempotencyKey,
            Value<int> targetVersion = const Value.absent(),
            Value<String?> payload = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> retryCount = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
          }) =>
              AuditSyncQueueCompanion.insert(
            id: id,
            auditId: auditId,
            sectionKey: sectionKey,
            operation: operation,
            idempotencyKey: idempotencyKey,
            targetVersion: targetVersion,
            payload: payload,
            status: status,
            retryCount: retryCount,
            lastError: lastError,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AuditSyncQueueTableProcessedTableManager = ProcessedTableManager<
    _$LocalDatabase,
    $AuditSyncQueueTable,
    AuditSyncQueueData,
    $$AuditSyncQueueTableFilterComposer,
    $$AuditSyncQueueTableOrderingComposer,
    $$AuditSyncQueueTableAnnotationComposer,
    $$AuditSyncQueueTableCreateCompanionBuilder,
    $$AuditSyncQueueTableUpdateCompanionBuilder,
    (
      AuditSyncQueueData,
      BaseReferences<_$LocalDatabase, $AuditSyncQueueTable, AuditSyncQueueData>
    ),
    AuditSyncQueueData,
    PrefetchHooks Function()>;
typedef $$AuditFilesTableCreateCompanionBuilder = AuditFilesCompanion Function({
  Value<int> id,
  required String auditId,
  required String sectionKey,
  required String roleOrKey,
  required String localPath,
  Value<String?> remoteUrl,
  Value<String> uploadStatus,
  Value<DateTime?> uploadedAt,
  required DateTime updatedAt,
});
typedef $$AuditFilesTableUpdateCompanionBuilder = AuditFilesCompanion Function({
  Value<int> id,
  Value<String> auditId,
  Value<String> sectionKey,
  Value<String> roleOrKey,
  Value<String> localPath,
  Value<String?> remoteUrl,
  Value<String> uploadStatus,
  Value<DateTime?> uploadedAt,
  Value<DateTime> updatedAt,
});

class $$AuditFilesTableFilterComposer
    extends Composer<_$LocalDatabase, $AuditFilesTable> {
  $$AuditFilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get auditId => $composableBuilder(
      column: $table.auditId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sectionKey => $composableBuilder(
      column: $table.sectionKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get roleOrKey => $composableBuilder(
      column: $table.roleOrKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get localPath => $composableBuilder(
      column: $table.localPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get remoteUrl => $composableBuilder(
      column: $table.remoteUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get uploadStatus => $composableBuilder(
      column: $table.uploadStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get uploadedAt => $composableBuilder(
      column: $table.uploadedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$AuditFilesTableOrderingComposer
    extends Composer<_$LocalDatabase, $AuditFilesTable> {
  $$AuditFilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get auditId => $composableBuilder(
      column: $table.auditId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sectionKey => $composableBuilder(
      column: $table.sectionKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get roleOrKey => $composableBuilder(
      column: $table.roleOrKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get localPath => $composableBuilder(
      column: $table.localPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get remoteUrl => $composableBuilder(
      column: $table.remoteUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get uploadStatus => $composableBuilder(
      column: $table.uploadStatus,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get uploadedAt => $composableBuilder(
      column: $table.uploadedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$AuditFilesTableAnnotationComposer
    extends Composer<_$LocalDatabase, $AuditFilesTable> {
  $$AuditFilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get auditId =>
      $composableBuilder(column: $table.auditId, builder: (column) => column);

  GeneratedColumn<String> get sectionKey => $composableBuilder(
      column: $table.sectionKey, builder: (column) => column);

  GeneratedColumn<String> get roleOrKey =>
      $composableBuilder(column: $table.roleOrKey, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<String> get remoteUrl =>
      $composableBuilder(column: $table.remoteUrl, builder: (column) => column);

  GeneratedColumn<String> get uploadStatus => $composableBuilder(
      column: $table.uploadStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get uploadedAt => $composableBuilder(
      column: $table.uploadedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AuditFilesTableTableManager extends RootTableManager<
    _$LocalDatabase,
    $AuditFilesTable,
    AuditFile,
    $$AuditFilesTableFilterComposer,
    $$AuditFilesTableOrderingComposer,
    $$AuditFilesTableAnnotationComposer,
    $$AuditFilesTableCreateCompanionBuilder,
    $$AuditFilesTableUpdateCompanionBuilder,
    (AuditFile, BaseReferences<_$LocalDatabase, $AuditFilesTable, AuditFile>),
    AuditFile,
    PrefetchHooks Function()> {
  $$AuditFilesTableTableManager(_$LocalDatabase db, $AuditFilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditFilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditFilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditFilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> auditId = const Value.absent(),
            Value<String> sectionKey = const Value.absent(),
            Value<String> roleOrKey = const Value.absent(),
            Value<String> localPath = const Value.absent(),
            Value<String?> remoteUrl = const Value.absent(),
            Value<String> uploadStatus = const Value.absent(),
            Value<DateTime?> uploadedAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              AuditFilesCompanion(
            id: id,
            auditId: auditId,
            sectionKey: sectionKey,
            roleOrKey: roleOrKey,
            localPath: localPath,
            remoteUrl: remoteUrl,
            uploadStatus: uploadStatus,
            uploadedAt: uploadedAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String auditId,
            required String sectionKey,
            required String roleOrKey,
            required String localPath,
            Value<String?> remoteUrl = const Value.absent(),
            Value<String> uploadStatus = const Value.absent(),
            Value<DateTime?> uploadedAt = const Value.absent(),
            required DateTime updatedAt,
          }) =>
              AuditFilesCompanion.insert(
            id: id,
            auditId: auditId,
            sectionKey: sectionKey,
            roleOrKey: roleOrKey,
            localPath: localPath,
            remoteUrl: remoteUrl,
            uploadStatus: uploadStatus,
            uploadedAt: uploadedAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AuditFilesTableProcessedTableManager = ProcessedTableManager<
    _$LocalDatabase,
    $AuditFilesTable,
    AuditFile,
    $$AuditFilesTableFilterComposer,
    $$AuditFilesTableOrderingComposer,
    $$AuditFilesTableAnnotationComposer,
    $$AuditFilesTableCreateCompanionBuilder,
    $$AuditFilesTableUpdateCompanionBuilder,
    (AuditFile, BaseReferences<_$LocalDatabase, $AuditFilesTable, AuditFile>),
    AuditFile,
    PrefetchHooks Function()>;

class $LocalDatabaseManager {
  final _$LocalDatabase _db;
  $LocalDatabaseManager(this._db);
  $$AuditDraftsTableTableManager get auditDrafts =>
      $$AuditDraftsTableTableManager(_db, _db.auditDrafts);
  $$AuditSectionsTableTableManager get auditSections =>
      $$AuditSectionsTableTableManager(_db, _db.auditSections);
  $$AuditSyncQueueTableTableManager get auditSyncQueue =>
      $$AuditSyncQueueTableTableManager(_db, _db.auditSyncQueue);
  $$AuditFilesTableTableManager get auditFiles =>
      $$AuditFilesTableTableManager(_db, _db.auditFiles);
}
