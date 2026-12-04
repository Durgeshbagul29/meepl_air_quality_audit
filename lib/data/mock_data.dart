import 'package:meepl_air_quality_audit/models/audit_model.dart';
import 'package:meepl_air_quality_audit/models/sh_observation_model.dart';
import 'package:meepl_air_quality_audit/models/user_model.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';

/// SAMPLE / DEMO DATA ONLY – not real MEEPL or BMC records.
class MockData {
  MockData._();

  static const UserModel demoUser = UserModel(
    name: 'Sample Audit Engineer',
    role: 'Audit Engineer (demo user)',
    email: 'demo.engineer@example.com',
    employeeId: 'DEMO-0001',
  );

  static AuditModel _base(String id, int daysAgo, String type, String ward, String siteId, String project) {
    final a = AuditModel(id: id, isSample: true, site: null);
    final s = a.site;
    s.monitoringDate = DateTime.now().subtract(Duration(days: daysAgo));
    s.reportNoSuffix = '2026/${id.substring(id.length - 3)}';
    s.siteId = siteId;
    s.ward = ward;
    s.developer = 'Sample Infrastructure Pvt. Ltd.';
    s.projectName = project;
    s.address = 'Sample address, Mumbai (demo data)';
    s.contactName = 'Sample Site Contact';
    s.contactMobile = '9000000000';
    s.costCategory = AppConstants.costBelow;
    s.monitorVendor = 'Sample Monitor Systems';
    s.makeModel = 'Sample Model X1';
    s.deviceId = 'DEV-DEMO-${id.substring(id.length - 3)}';
    s.installationDate = DateTime(2026, 1, 15);
    s.regLat = '19.0760';
    s.regLng = '72.8777';
    s.obsLat = '19.0761';
    s.obsLng = '72.8778';
    s.weather = 'Clear';
    s.siteStatus = 'Working';
    s.sensorStatus = 'Working';
    s.bamStatus = 'Working';
    s.auditType = type;
    s.windowFrom = '09:00';
    s.windowTo = type == AppConstants.type4h ? '13:00' : '17:00';
    s.vanNumber = 'MH-00-DEMO-0000';
    s.auditEngineer = 'Sample Audit Engineer';
    s.fieldAssistant = 'Sample Field Assistant';
    s.driver = 'Sample Driver';
    s.inletDistance = '2.5';
    s.sensorInletHeight = AppConstants.heightAbove;
    s.bamInletHeight = AppConstants.heightAbove;
    return a;
  }

  static void _fillB(AuditModel a) {
    for (final i in a.instruments) {
      i.makeModel = 'Sample ${i.instrument} Model';
      i.serialNo = 'SN-DEMO-${i.instrument.length}';
      i.lastCalibration = DateTime(2026, 2, 1);
    }
  }

  static void _fillC(AuditModel a) {
    for (final c in a.compliance) {
      c.answerYes = !c.isTamperCheck;
      c.photoNo = c.code.substring(1);
    }
  }

  static void _fillD(AuditModel a) {
    final n = a.site.hourCount;
    for (var i = 0; i < n; i++) {
      final r = a.hourly[i];
      r.timeSlot = '${(9 + i).toString().padLeft(2, '0')}:00–${(10 + i).toString().padLeft(2, '0')}:00';
      r.sensorPm10 = (92 + i * 3).toString();
      r.bamPm10 = (88 + i * 3).toString();
      r.sensorPm25 = (44 + i).toString();
      r.bamPm25 = (42 + i).toString();
      r.temperature = (30 + i * 0.5).toStringAsFixed(1);
      r.rh = (62 - i).toString();
      r.ws = '1.${i % 10}';
      r.wd = 'SW';
      r.remarks = 'Sample activity';
    }
  }

  static void _fillE(AuditModel a) {
    if (!a.site.is8h) return;
    final g = a.gravimetric;
    g.nablReportNo = 'NABL-DEMO-001';
    g.resultsEntered = true;
    g.pm10.sensorAvg = '100';
    g.pm10.bamAvg = '96';
    g.pm10.gravimetric = '98';
    g.pm10.sensorVsGravPct = '2.0';
    g.pm10.bamVsGravPct = '-2.0';
    g.pm25.sensorAvg = '48';
    g.pm25.bamAvg = '46';
    g.pm25.gravimetric = '47';
    g.pm25.sensorVsGravPct = '2.1';
    g.pm25.bamVsGravPct = '-2.1';
  }

  static void _fillF(AuditModel a) {
    final f = a.statistical;
    final n = a.site.hourCount.toString();
    f.nPm10 = n;
    f.nPm25 = n;
    f.r2Pm10 = '0.91';
    f.r2Pm25 = '0.88';
    f.biasPm10 = '4.0';
    f.biasPm25 = '2.0';
    f.rmsePm10 = '4.3';
    f.rmsePm25 = '2.2';
  }

  static void _fillG(AuditModel a) {
    a.meteorological.temperature
      ..min = '29'
      ..max = '34'
      ..avg = '31.5';
    a.meteorological.humidity
      ..min = '52'
      ..max = '65'
      ..avg = '58';
  }

  static void _fillH(AuditModel a) {
    final o = a.observation;
    o.activities = 'Sample: excavation and material handling (demo data).';
    o.dustControls.addAll(['Sprinkling', 'Barricading']);
    o.interruptions = 'None';
    o.photoNumbers = '1–12';
    o.rawDataFile = 'sample_raw_data.csv';
    o.attachments.add(AttachmentModel(id: 'att-${a.id}', label: 'Sample photo placeholder'));
  }

  static void _fillI(AuditModel a) {
    a.conclusion.selected = AppConstants.cCompliant;
    a.conclusion.recheck = AppConstants.recheckNo;
    final v = <String, String>{
      'site': a.site.siteId,
      'hours': a.site.hourCount.toString(),
      'r2_10': '0.91',
      'r2_25': '0.88',
      'dev_10': '4.3',
      'dev_25': '4.6',
      'grav': '5',
    };
    a.conclusion.values[AppConstants.cCompliant] = v;
  }

  static void _fillJ(AuditModel a) {
    for (final s in a.signoffs) {
      s.name = 'Sample ${s.role.split(',').first}';
      s.signedDate = a.site.monitoringDate;
      s.signedTime = '17:30';
      s.isSigned = true; // sample record: no PNG file exists for demo data
    }
  }

  /// Fills the first [sections] sections (0–10) of [a].
  static void _fill(AuditModel a, int sections) {
    final fns = <void Function(AuditModel)>[
      (_) {}, _fillB, _fillC, _fillD, _fillE, _fillF, _fillG, _fillH, _fillI, _fillJ,
    ];
    for (var i = 0; i < sections && i < fns.length; i++) {
      fns[i](a);
    }
  }

  static List<AuditModel> sampleAudits() {
    final list = <AuditModel>[];

    final a1 = _base('AUD-SAMPLE-001', 2, AppConstants.type8h, 'K/East', 'BMC-MCGM-001', 'Construction Site Audit');
    _fill(a1, 10);
    a1.status = AppConstants.stCompleted;
    a1.saveCount = 2;
    list.add(a1);

    final a2 = _base('AUD-SAMPLE-002', 5, AppConstants.type4h, 'H/West', 'BMC-MCGM-014', 'Sample Residential Tower');
    _fill(a2, 10);
    a2.status = AppConstants.stSubmitted;
    a2.saveCount = 3;
    list.add(a2);

    final a3 = _base('AUD-SAMPLE-003', 1, AppConstants.type8h, 'P/North', 'BMC-MCGM-027', 'Sample Metro Depot Works');
    _fill(a3, 5);
    a3.status = AppConstants.stInProgress;
    a3.saveCount = 2;
    list.add(a3);

    final a4 = _base('AUD-SAMPLE-004', 0, AppConstants.typeRecheck, 'G/South', 'BMC-MCGM-033', 'Sample Commercial Complex');
    _fill(a4, 2);
    a4.status = AppConstants.stDraft;
    a4.saveCount = 1;
    list.add(a4);

    final a5 = _base('AUD-SAMPLE-005', 9, AppConstants.type4h, 'M/East', 'BMC-MCGM-041', 'Sample Road Widening Project');
    _fill(a5, 7);
    a5.status = AppConstants.stInProgress;
    a5.saveCount = 2;
    list.add(a5);

    return list;
  }
}
