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
  String sensorInletHeight;
  String bamInletHeight;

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
    this.sensorInletHeight = '',
    this.bamInletHeight = '',
  });

  String get reportNo => '${AppConstants.reportNoPrefix}$reportNoSuffix';
  bool get is4h => auditType == AppConstants.type4h;
  bool get isRecheck => auditType == AppConstants.typeRecheck;

  /// 8-hour layout applies to '8-h BAM + RDS + FPS' and to 'Recheck'
  /// (the source defines the recheck as an 8-h recheck).
  bool get is8h => auditType == AppConstants.type8h || isRecheck;
  int get hourCount => is4h ? 4 : 8;

  Map<String, dynamic> toJson() => {
        'monitoringDate': monitoringDate?.toIso8601String(),
        'reportNoSuffix': reportNoSuffix,
        'siteId': siteId,
        'ward': ward,
        'developer': developer,
        'projectName': projectName,
        'address': address,
        'contactName': contactName,
        'contactMobile': contactMobile,
        'costCategory': costCategory,
        'monitorVendor': monitorVendor,
        'makeModel': makeModel,
        'deviceId': deviceId,
        'installationDate': installationDate?.toIso8601String(),
        'regLat': regLat,
        'regLng': regLng,
        'obsLat': obsLat,
        'obsLng': obsLng,
        'weather': weather,
        'siteStatus': siteStatus,
        'sensorStatus': sensorStatus,
        'bamStatus': bamStatus,
        'auditType': auditType,
        'windowFrom': windowFrom,
        'windowTo': windowTo,
        'vanNumber': vanNumber,
        'auditEngineer': auditEngineer,
        'fieldAssistant': fieldAssistant,
        'driver': driver,
        'inletDistance': inletDistance,
        'sensorInletHeight': sensorInletHeight,
        'bamInletHeight': bamInletHeight,
      };

  factory SiteModel.fromJson(Map<String, dynamic> json) => SiteModel(
        monitoringDate: json['monitoringDate'] == null
            ? null
            : DateTime.tryParse(json['monitoringDate'] as String),
        reportNoSuffix: (json['reportNoSuffix'] ?? '') as String,
        siteId: (json['siteId'] ?? '') as String,
        ward: (json['ward'] ?? '') as String,
        developer: (json['developer'] ?? '') as String,
        projectName: (json['projectName'] ?? '') as String,
        address: (json['address'] ?? '') as String,
        contactName: (json['contactName'] ?? '') as String,
        contactMobile: (json['contactMobile'] ?? '') as String,
        costCategory: (json['costCategory'] ?? '') as String,
        monitorVendor: (json['monitorVendor'] ?? '') as String,
        makeModel: (json['makeModel'] ?? '') as String,
        deviceId: (json['deviceId'] ?? '') as String,
        installationDate: json['installationDate'] == null
            ? null
            : DateTime.tryParse(json['installationDate'] as String),
        regLat: (json['regLat'] ?? '') as String,
        regLng: (json['regLng'] ?? '') as String,
        obsLat: (json['obsLat'] ?? '') as String,
        obsLng: (json['obsLng'] ?? '') as String,
        weather: (json['weather'] ?? '') as String,
        siteStatus: (json['siteStatus'] ?? '') as String,
        sensorStatus: (json['sensorStatus'] ?? '') as String,
        bamStatus: (json['bamStatus'] ?? '') as String,
        auditType: (json['auditType'] ?? '') as String,
        windowFrom: (json['windowFrom'] ?? '') as String,
        windowTo: (json['windowTo'] ?? '') as String,
        vanNumber: (json['vanNumber'] ?? '') as String,
        auditEngineer: (json['auditEngineer'] ?? '') as String,
        fieldAssistant: (json['fieldAssistant'] ?? '') as String,
        driver: (json['driver'] ?? '') as String,
        inletDistance: (json['inletDistance'] ?? '') as String,
        sensorInletHeight: (json['sensorInletHeight'] ?? '') as String,
        bamInletHeight: (json['bamInletHeight'] ?? '') as String,
      );
}
