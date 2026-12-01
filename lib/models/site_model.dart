import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';

/// SECTION A data – Site and Monitoring Details.
class SiteModel {
  DateTime? monitoringDate;
  String reportNoSuffix;
  String siteId;
  String ward;
  String developer;
  String projectName;
  String address;
  String contactName;
  String contactMobile;
  String costCategory; // '' | below | above
  String monitorVendor;
  String makeModel;
  String deviceId;
  DateTime? installationDate;
  String regLat;
  String regLng;
  String obsLat;
  String obsLng;
  String weather;
  String siteStatus;
  String sensorStatus;
  String bamStatus;
  String auditType;
  String windowFrom; // HH:mm
  String windowTo; // HH:mm
  String vanNumber;
  String auditEngineer;
  String fieldAssistant;
  String driver;
  String inletDistance;
  String inletHeight;

  SiteModel({
    this.monitoringDate,
    this.reportNoSuffix = '',
    this.siteId = '',
    this.ward = '',
    this.developer = '',
    this.projectName = '',
    this.address = '',
    this.contactName = '',
    this.contactMobile = '',
    this.costCategory = '',
    this.monitorVendor = '',
    this.makeModel = '',
    this.deviceId = '',
    this.installationDate,
    this.regLat = '',
    this.regLng = '',
    this.obsLat = '',
    this.obsLng = '',
    this.weather = '',
    this.siteStatus = '',
    this.sensorStatus = '',
    this.bamStatus = '',
    this.auditType = '',
    this.windowFrom = '',
    this.windowTo = '',
    this.vanNumber = '',
    this.auditEngineer = '',
    this.fieldAssistant = '',
    this.driver = '',
    this.inletDistance = '',
    this.inletHeight = '',
  });

  String get reportNo => '${AppConstants.reportNoPrefix}$reportNoSuffix';
  bool get is4h => auditType == AppConstants.type4h;
  bool get isRecheck => auditType == AppConstants.typeRecheck;

  /// 8-hour layout applies to '8-h BAM + RDS + FPS' and to 'Recheck'
  /// (the source defines the recheck as an 8-h recheck).
  bool get is8h => auditType == AppConstants.type8h || isRecheck;
  int get hourCount => is4h ? 4 : 8;
}
