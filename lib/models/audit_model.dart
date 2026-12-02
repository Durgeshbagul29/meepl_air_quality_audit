import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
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

/// One complete Format D-01 audit record (in-memory in this phase).
class AuditModel {
  final String id;
  String status;
  final bool isSample;
  final DateTime createdAt;
  DateTime updatedAt;
  int saveCount;

  SiteModel site;
  List<InstrumentModel> instruments;
  List<ComplianceModel> compliance;
  List<HourlyReadingModel> hourly;
  GravimetricModel gravimetric;
  StatisticalModel statistical;
  MeteorologicalModel meteorological;
  ObservationModel observation;
  ConclusionModel conclusion;
  List<SignoffModel> signoffs;

  AuditModel({
    required this.id,
    this.status = AppConstants.stDraft,
    this.isSample = false,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.saveCount = 0,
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
}
