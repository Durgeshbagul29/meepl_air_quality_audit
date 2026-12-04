import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/constants/audit_status.dart';
import 'package:meepl_air_quality_audit/models/sc_compliance_model.dart';
import 'package:meepl_air_quality_audit/models/si_conclusion_model.dart';
import 'package:meepl_air_quality_audit/models/se_gravimetric_model.dart';
import 'package:meepl_air_quality_audit/models/sd_hourly_reading_model.dart';
import 'package:meepl_air_quality_audit/models/sb_instrument_model.dart';
import 'package:meepl_air_quality_audit/models/sg_meteorological_model.dart';
import 'package:meepl_air_quality_audit/models/sh_observation_model.dart';
import 'package:meepl_air_quality_audit/models/sj_signoff_model.dart';
import 'package:meepl_air_quality_audit/models/sa_site_model.dart';
import 'package:meepl_air_quality_audit/models/sf_statistical_model.dart';

/// One complete Format D-01 audit record.
class AuditModel {
  final String id;
  String? serverId;
  String status;
  String syncStatus;
  final bool isSample;
  final DateTime createdAt;
  DateTime updatedAt;
  DateTime? lastSyncedAt;
  int saveCount;
  int version;

  SiteModel site;
  List<InstrumentModel> instruments;
  List<ComplianceModel> compliance;
  AttachmentModel? compliancePhoto;
  List<HourlyReadingModel> hourly;
  GravimetricModel gravimetric;
  StatisticalModel statistical;
  MeteorologicalModel meteorological;
  ObservationModel observation;
  ConclusionModel conclusion;
  List<SignoffModel> signoffs;

  AuditModel({
    required this.id,
    this.serverId,
    this.status = AppConstants.stDraft,
    this.syncStatus = 'pending',
    this.isSample = false,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.lastSyncedAt,
    this.saveCount = 0,
    this.version = 1,
    SiteModel? site,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now(),
        site = site ?? SiteModel(),
        instruments = AppConstants.instrumentNames.map((n) => InstrumentModel(instrument: n)).toList(),
        compliance = AppConstants.complianceChecks
            .map((c) => ComplianceModel(code: c[0], text: c[1], clause: c[2]))
            .toList(),
        hourly = List.generate(8, (i) => HourlyReadingModel(hour: i + 1)),
        gravimetric = GravimetricModel(),
        statistical = StatisticalModel(),
        meteorological = MeteorologicalModel(),
        observation = ObservationModel(),
        conclusion = ConclusionModel(),
        signoffs = AppConstants.signoffRoles.map((r) => SignoffModel(role: r)).toList();

  int get deficiencyCount => compliance.where((c) => c.isDeficiency).length;
  int get unansweredChecks => compliance.where((c) => !c.isAnswered).length;
  bool get isDraftLike => status == AppConstants.stDraft || status == AppConstants.stInProgress;

  /// Serializes a single section [sectionKey] (`SA`..`SJ`) to a JSON-compatible map.
  Map<String, dynamic> sectionToJson(String sectionKey) {
    switch (sectionKey) {
      case AuditSectionKeys.sa:
        return site.toJson();
      case AuditSectionKeys.sb:
        return {'instruments': instruments.map((e) => e.toJson()).toList()};
      case AuditSectionKeys.sc:
        return {
          'compliance': compliance.map((e) => e.toJson()).toList(),
          'compliancePhoto': compliancePhoto?.toJson(),
        };
      case AuditSectionKeys.sd:
        return {'hourly': hourly.map((e) => e.toJson()).toList()};
      case AuditSectionKeys.se:
        return gravimetric.toJson();
      case AuditSectionKeys.sf:
        return statistical.toJson();
      case AuditSectionKeys.sg:
        return meteorological.toJson();
      case AuditSectionKeys.sh:
        return observation.toJson();
      case AuditSectionKeys.si:
        return conclusion.toJson();
      case AuditSectionKeys.sj:
        return {'signoffs': signoffs.map((e) => e.toMap()).toList()};
      default:
        throw ArgumentError.value(sectionKey, 'sectionKey', 'Unknown section key');
    }
  }

  /// Restores a single section [sectionKey] (`SA`..`SJ`) from a JSON map.
  void applySectionJson(String sectionKey, Map<String, dynamic> json) {
    switch (sectionKey) {
      case AuditSectionKeys.sa:
        site = SiteModel.fromJson(json);
        break;
      case AuditSectionKeys.sb:
        final list = (json['instruments'] as List<dynamic>? ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(InstrumentModel.fromJson)
            .toList();
        if (list.isNotEmpty) instruments = list;
        break;
      case AuditSectionKeys.sc:
        final list = (json['compliance'] as List<dynamic>? ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(ComplianceModel.fromJson)
            .toList();
        if (list.isNotEmpty) compliance = list;
        final photoJson = json['compliancePhoto'];
        compliancePhoto = photoJson is Map<String, dynamic>
            ? AttachmentModel.fromJson(photoJson)
            : null;
        break;
      case AuditSectionKeys.sd:
        final list = (json['hourly'] as List<dynamic>? ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(HourlyReadingModel.fromJson)
            .toList();
        if (list.isNotEmpty) hourly = list;
        break;
      case AuditSectionKeys.se:
        gravimetric = GravimetricModel.fromJson(json);
        break;
      case AuditSectionKeys.sf:
        statistical = StatisticalModel.fromJson(json);
        break;
      case AuditSectionKeys.sg:
        meteorological = MeteorologicalModel.fromJson(json);
        break;
      case AuditSectionKeys.sh:
        observation = ObservationModel.fromJson(json);
        break;
      case AuditSectionKeys.si:
        conclusion = ConclusionModel.fromJson(json);
        break;
      case AuditSectionKeys.sj:
        final list = (json['signoffs'] as List<dynamic>? ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(SignoffModel.fromMap)
            .toList();
        if (list.isNotEmpty) signoffs = list;
        break;
      default:
        throw ArgumentError.value(sectionKey, 'sectionKey', 'Unknown section key');
    }
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'serverId': serverId,
        'status': status,
        'syncStatus': syncStatus,
        'isSample': isSample,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
        'lastSyncedAt': lastSyncedAt?.toIso8601String(),
        'saveCount': saveCount,
        'version': version,
        'sections': {
          for (final key in AuditSectionKeys.all) key: sectionToJson(key),
        },
      };

  factory AuditModel.fromJson(Map<String, dynamic> json) {
    final model = AuditModel(
      id: (json['id'] ?? '') as String,
      serverId: json['serverId'] as String?,
      status: (json['status'] ?? AppConstants.stDraft) as String,
      syncStatus: (json['syncStatus'] ?? 'pending') as String,
      isSample: (json['isSample'] ?? false) as bool,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.tryParse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.tryParse(json['updatedAt'] as String),
      lastSyncedAt: json['lastSyncedAt'] == null
          ? null
          : DateTime.tryParse(json['lastSyncedAt'] as String),
      saveCount: (json['saveCount'] ?? 0) as int,
      version: (json['version'] ?? 1) as int,
    );
    final sections = json['sections'];
    if (sections is Map<String, dynamic>) {
      for (final key in AuditSectionKeys.all) {
        final sectionData = sections[key];
        if (sectionData is Map<String, dynamic>) {
          model.applySectionJson(key, sectionData);
        }
      }
    }
    return model;
  }
}
