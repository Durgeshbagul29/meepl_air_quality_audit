import 'package:meepl_air_quality_audit/models/audit_model.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/formatters/date_time_utils.dart';

/// Section completion rules, documented calculations and advisory checks.
class ValidationService {
  // ---- documented calculations ------------------------------------------

  /// Deviation (%) = (Sensor − BAM) ÷ BAM × 100. Returns null when a value is
  /// missing/invalid or BAM is zero (never Infinity / NaN).
  double? deviation(String sensor, String bam) {
    final s = double.tryParse(sensor.trim());
    final b = double.tryParse(bam.trim());
    if (s == null || b == null || b == 0) return null;
    final d = (s - b) / b * 100;
    return d.isFinite ? d : null;
  }

  String fmt(double? v, {int digits = 1}) => v == null ? '—' : v.toStringAsFixed(digits);

  List<double> _values(AuditModel a, String Function(dynamic r) pick) {
    final out = <double>[];
    for (final r in a.hourly.take(a.site.hourCount)) {
      if (r.invalid) continue;
      final v = double.tryParse(pick(r).trim());
      if (v != null) out.add(v);
    }
    return out;
  }

  double? average(AuditModel a, String Function(dynamic r) pick) {
    final v = _values(a, pick);
    if (v.isEmpty) return null;
    return v.reduce((x, y) => x + y) / v.length;
  }

  /// Average of the valid hourly deviations.
  double? averageDeviation(AuditModel a, {required bool pm10}) {
    final devs = <double>[];
    for (final r in a.hourly.take(a.site.hourCount)) {
      if (r.invalid) continue;
      final d = pm10 ? deviation(r.sensorPm10, r.bamPm10) : deviation(r.sensorPm25, r.bamPm25);
      if (d != null) devs.add(d);
    }
    if (devs.isEmpty) return null;
    return devs.reduce((x, y) => x + y) / devs.length;
  }

  /// Number of valid paired hours (both sensor and BAM entered, hour not INV).
  int validPairs(AuditModel a, {required bool pm10}) {
    var n = 0;
    for (final r in a.hourly.take(a.site.hourCount)) {
      if (r.invalid) continue;
      final s = double.tryParse((pm10 ? r.sensorPm10 : r.sensorPm25).trim());
      final b = double.tryParse((pm10 ? r.bamPm10 : r.bamPm25).trim());
      if (s != null && b != null) n++;
    }
    return n;
  }

  /// Required valid hours: ≥75% of hours (3/4 or 6/8).
  int requiredValidHours(AuditModel a) => (a.site.hourCount * 0.75).ceil();

  /// Hours (valid pairs) whose absolute deviation exceeds 50%.
  int hoursAbove50(AuditModel a, {required bool pm10}) {
    var n = 0;
    for (final r in a.hourly.take(a.site.hourCount)) {
      if (r.invalid) continue;
      final d = pm10 ? deviation(r.sensorPm10, r.bamPm10) : deviation(r.sensorPm25, r.bamPm25);
      if (d != null && d.abs() > 50) n++;
    }
    return n;
  }

  // ---- Section F criteria -------------------------------------------------

  /// null = not entered, true/false = meets / does not meet.
  bool? meetsN(AuditModel a, String n) {
    final v = double.tryParse(n.trim());
    return v == null ? null : v >= requiredValidHours(a);
  }

  bool? meetsR2(String r2) {
    final v = double.tryParse(r2.trim());
    return v == null ? null : v > 0.70;
  }

  // ---- Section I advisory -------------------------------------------------

  /// Advisory only – returns null when data are incomplete, so nothing is
  /// auto-classified from missing data.
  String? advisoryClassification(AuditModel a) {
    if (a.unansweredChecks > 0) return null;
    final r10 = double.tryParse(a.statistical.r2Pm10.trim());
    final r25 = double.tryParse(a.statistical.r2Pm25.trim());
    if (r10 == null || r25 == null) return null;
    if (r10 <= 0.70 || r25 <= 0.70 || a.deficiencyCount > 0) return AppConstants.cNonCompliant;
    return AppConstants.cCompliant;
  }

  // ---- Section completion ---------------------------------------------------

  List<String> missing(AuditModel a, int section) {
    final m = <String>[];
    void req(bool ok, String label) {
      if (!ok) m.add(label);
    }

    bool t(String s) => s.trim().isNotEmpty;
    switch (section) {
      case 0:
        final s = a.site;
        req(s.monitoringDate != null, 'Date of monitoring');
        req(t(s.reportNoSuffix), 'Report No.');
        req(t(s.siteId), 'Site ID');
        req(t(s.ward), 'Ward / Zone');
        req(t(s.developer), 'Developer / Contractor');
        req(t(s.projectName), 'Project name');
        req(t(s.address), 'Site address');
        req(t(s.contactName), 'Site contact name');
        req(RegExp(r'^[0-9]{10}$').hasMatch(s.contactMobile.trim()), 'Site contact mobile (10 digits)');
        req(t(s.costCategory), 'Project cost category');
        req(t(s.monitorVendor), 'Monitor vendor');
        req(t(s.makeModel), 'Make / Model');
        req(t(s.deviceId), 'Device ID');
        req(s.installationDate != null, 'Date of installation');
        req(double.tryParse(s.regLat.trim()) != null && double.tryParse(s.regLng.trim()) != null, 'Registered GPS');
        req(double.tryParse(s.obsLat.trim()) != null && double.tryParse(s.obsLng.trim()) != null, 'Observed GPS');
        req(t(s.weather), 'Weather at start');
        req(t(s.siteStatus), 'Construction site status');
        req(t(s.sensorStatus), 'Sensor-based Equipment status');
        req(t(s.bamStatus), 'Beta Attenuated Monitor status');
        req(t(s.auditType), 'Audit type');
        req(t(s.windowFrom) && t(s.windowTo), 'Monitoring window (From / To)');
        req(t(s.vanNumber), 'Van number');
        req(t(s.auditEngineer), 'Audit Engineer');
        req(t(s.fieldAssistant), 'Field Assistant');
        req(t(s.driver), 'Driver');
        req(double.tryParse(s.inletDistance.trim()) != null, 'Reference inlet distance (m)');
        req(t(s.sensorInletHeight), 'Sensor-based inlet height from ground');
        req(t(s.bamInletHeight), 'BAM inlet height from ground');
        break;
      case 1:
        for (final i in a.instruments) {
          final needed = i.instrument == 'BAM analyser' ||
              i.instrument == 'Weather station' ||
              a.site.is8h;
          if (needed && !i.isFilled) m.add('${i.instrument}: make/model, serial no., calibration date');
        }
        break;
      case 2:
        for (final c in a.compliance) {
          if (!c.isAnswered) m.add('${c.code} not answered');
        }
        break;
      case 3:
        for (final r in a.hourly.take(a.site.hourCount)) {
          if (r.invalid) continue;
          final ok = [r.sensorPm10, r.bamPm10, r.sensorPm25, r.bamPm25]
              .every((v) => double.tryParse(v.trim()) != null);
          if (!ok) m.add('Hour ${r.hour}: PM10/PM2.5 sensor & BAM values (or mark INV)');
        }
        break;
      case 4:
        if (!a.site.is8h) break;
        final g = a.gravimetric;
        if (g.provisional) break;
        req(t(g.nablReportNo), 'NABL report number');
        req(g.resultsEntered, 'Results entered (or mark PROVISIONAL)');
        req(g.rows.every((r) => r.isFilled), 'All gravimetric comparison values');
        break;
      case 5:
        final f = a.statistical;
        for (final v in [
          f.nPm10, f.nPm25, f.r2Pm10, f.r2Pm25, f.biasPm10, f.biasPm25, f.rmsePm10, f.rmsePm25
        ]) {
          if (double.tryParse(v.trim()) == null) {
            m.add('All statistical values (n, R², mean bias, RMSE)');
            break;
          }
        }
        break;
      case 6:
        for (final r in a.meteorological.rows) {
          if (!r.isFilled) m.add('${r.parameter}: minimum, maximum, average');
        }
        break;
      case 7:
        req(t(a.observation.activities), 'Construction activities');
        req(t(a.observation.photoNumbers), 'Photographs taken (numbers)');
        break;
      case 8:
        req(a.conclusion.selected != null, 'Conclusion selection');
        req(t(a.conclusion.recheck), 'Recheck recommended');
        break;
      case 9:
        for (final s in a.signoffs) {
          if (s.name.trim().isEmpty) m.add('${s.role}: name');
          if (!s.isSigned) m.add('${s.role}: signature');
        }
        break;
    }
    return m;
  }

  bool isComplete(AuditModel a, int section) => missing(a, section).isEmpty;

  int completedSections(AuditModel a) {
    var n = 0;
    for (var i = 0; i < AppConstants.sections.length; i++) {
      if (isComplete(a, i)) n++;
    }
    return n;
  }

  int percent(AuditModel a) => (completedSections(a) * 100 / AppConstants.sections.length).round();

  String monitoringLabel(AuditModel a) => DateTimeUtils.formatDate(a.site.monitoringDate);
}
