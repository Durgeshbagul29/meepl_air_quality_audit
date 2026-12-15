import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/constants/audit_status.dart';
import 'package:meepl_air_quality_audit/models/sb_compliance_model.dart';
import 'package:meepl_air_quality_audit/models/sg_conclusion_model.dart';
import 'package:meepl_air_quality_audit/models/sd_gravimetric_model.dart';
import 'package:meepl_air_quality_audit/models/sc_hourly_reading_model.dart';
import 'package:meepl_air_quality_audit/models/sf_observation_model.dart';
import 'package:meepl_air_quality_audit/models/sa_site_model.dart';
import 'package:meepl_air_quality_audit/models/se_statistical_model.dart';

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
  List<ComplianceModel> compliance;
  List<AttachmentModel> compliancePhotos;
  List<HourlyReadingModel> hourly;
  GravimetricModel gravimetric;
  StatisticalModel statistical;
  ObservationModel observation;
  ConclusionModel conclusion;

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
        compliance = AppConstants.complianceChecks
            .map((c) => ComplianceModel(
                  code: c[0],
                  text: c[1],
                  clause: c.length > 2 ? c[2] : '',
                ))
            .toList(),
        compliancePhotos = [],
        hourly = List.generate(8, (i) => HourlyReadingModel(hour: i + 1)),
        gravimetric = GravimetricModel(),
        statistical = StatisticalModel(),
        observation = ObservationModel(),
        conclusion = ConclusionModel();

  int get deficiencyCount => compliance.where((c) => c.isDeficiency).length;
  int get unansweredChecks => compliance.where((c) => !c.isAnswered).length;
  bool get isDraftLike => status == AppConstants.stDraft || status == AppConstants.stInProgress;

  /// Serializes a single section [sectionKey] (`SA`–`SG`) to a JSON-compatible map.
  Map<String, dynamic> sectionToJson(String sectionKey) {
    switch (sectionKey) {
      case AuditSectionKeys.sa:
        return site.toJson();
      case AuditSectionKeys.sb:
        return {
          'compliance': compliance.map((e) => e.toJson()).toList(),
          'compliancePhotos': compliancePhotos.map((e) => e.toJson()).toList(),
        };
      case AuditSectionKeys.sc:
        return {'hourly': hourly.map((e) => e.toJson()).toList()};
      case AuditSectionKeys.sd:
        return gravimetric.toJson();
      case AuditSectionKeys.se:
        return statistical.toJson();
      case AuditSectionKeys.sf:
        return observation.toJson();
      case AuditSectionKeys.sg:
        return conclusion.toJson();
      default:
        throw ArgumentError.value(sectionKey, 'sectionKey', 'Unknown section key');
    }
  }

  /// Restores a single section [sectionKey] from a JSON map.
  void applySectionJson(String sectionKey, Map<String, dynamic> json) {
    switch (sectionKey) {
      case AuditSectionKeys.sa:
        site = SiteModel.fromJson(json);
        break;
      case AuditSectionKeys.sb:
        final list = (json['compliance'] as List<dynamic>? ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(ComplianceModel.fromJson)
            .toList();
        if (list.isNotEmpty) compliance = list;
        final photosList = (json['compliancePhotos'] as List<dynamic>? ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(AttachmentModel.fromJson)
            .toList();
        if (photosList.isNotEmpty) {
          compliancePhotos = photosList;
        } else {
          final photoJson = json['compliancePhoto'];
          compliancePhotos = photoJson is Map<String, dynamic>
              ? [AttachmentModel.fromJson(photoJson)]
              : [];
        }
        break;
      case AuditSectionKeys.sc:
        final list = (json['hourly'] as List<dynamic>? ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(HourlyReadingModel.fromJson)
            .toList();
        if (list.isNotEmpty) hourly = list;
        break;
      case AuditSectionKeys.sd:
        gravimetric = GravimetricModel.fromJson(json);
        break;
      case AuditSectionKeys.se:
        statistical = StatisticalModel.fromJson(json);
        break;
      case AuditSectionKeys.sf:
        observation = ObservationModel.fromJson(json);
        break;
      case AuditSectionKeys.sg:
        conclusion = ConclusionModel.fromJson(json);
        break;
      case 'SH':
      case 'SI':
      case 'SJ':
        // Legacy removed sections in existing local drafts are safely ignored.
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
