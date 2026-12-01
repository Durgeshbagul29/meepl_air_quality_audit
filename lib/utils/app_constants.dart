/// Constants taken from Format D-01 (Daily Site Monitoring Datasheet).
class SectionInfo {
  final String letter;
  final String title;
  final String description;
  const SectionInfo(this.letter, this.title, this.description);
  String get label => 'SECTION $letter';
  String get full => 'Section $letter – $title';
}

class ConclusionTemplate {
  /// Plain strings are literal text; strings starting with '{' and ending
  /// with '}' are blanks keyed by name.
  final List<String> segments;
  final Map<String, String> labels;
  const ConclusionTemplate(this.segments, this.labels);
}

class AppConstants {
  AppConstants._();

  static const String appName = 'MEEPL Air Quality Audit';
  static const String company = 'MAHABAL ENVIRO ENGINEERS PVT. LTD. (MEEPL)';
  static const String projectTitle =
      'Third Party Auditing of the Performance of Sensor-based Air Quality Monitors installed at Construction Sites in Mumbai – Brihanmumbai Municipal Corporation (BMC)';
  static const String formTitle = 'Daily Site Monitoring Datasheet';
  static const String formId = 'Format D-01';
  static const String reportNoPrefix = 'MEEPL/BMC-SAQM/D-01/';
  static const String mockNotice =
      'Demo build: all records are sample data held in memory for this session only. Nothing is stored permanently or sent to any server.';

  // Audit types
  static const String type4h = '4-h BAM only';
  static const String type8h = '8-h BAM + RDS + FPS';
  static const String typeRecheck = 'Recheck';
  static const List<String> auditTypes = [type4h, type8h, typeRecheck];

  // Statuses
  static const String stDraft = 'Draft';
  static const String stInProgress = 'In Progress';
  static const String stCompleted = 'Completed';
  static const String stSubmitted = 'Submitted';
  static const List<String> statuses = [stDraft, stInProgress, stCompleted, stSubmitted];

  static const List<String> wards = [
    'A', 'B', 'C', 'D', 'E', 'F/South', 'F/North', 'G/South', 'G/North', 'H/East', 'H/West',
    'K/East', 'K/West', 'P/South', 'P/North', 'R/South', 'R/Central', 'R/North', 'L', 'M/East',
    'M/West', 'N', 'S', 'T',
  ];

  // Section A options
  static const String costBelow = 'below';
  static const String costAbove = 'above';
  static const Map<String, String> costCategories = {
    costBelow: 'Below ₹1,000 crore (Sensor-based Equipment)',
    costAbove: 'Above ₹1,000 crore (Beta Attenuated Monitor or BAM)',
  };
  static const List<String> weather = ['Clear', 'Haze', 'Overcast', 'Rain'];
  static const List<String> workingStatus = ['Working', 'Non-working'];
  static const List<String> workingStatusNA = ['Working', 'Non-working', 'N.A.'];
  static const String heightAbove = 'Above 3m from ground';
  static const String heightBelow = 'Below 3m from ground';
  static const List<String> inletHeights = [heightAbove, heightBelow];

  static const List<String> instrumentNames = [
    'BAM analyser', 'RDS (PM10)', 'FPS (PM2.5)', 'Weather station'
  ];

  static const String complianceTitle =
      'Compliance Checks – BMC Circular DMC/Env. & CC/1184 dt. 30.12.2025';
  static const List<List<String>> complianceChecks = [
    ['C1', 'LED display installed and working', 'cl. 4(d)'],
    ['C2', 'LED display pixel pitch P6 or better', 'cl. 4(d)'],
    ['C3', 'LED display value matches BMC Central Server value', 'cl. 4(c), 4(d)'],
    ['C4', 'Data relayed continuously in real time to BMC Central Server', 'cl. 4(c)'],
    ['C5', 'Post-paid SIM / stable internet connection', 'cl. 4(c)'],
    ['C6', 'Monitor and LED display at prescribed location', 'cl. 4(e)'],
    ['C7', 'Monitor type matches project cost category', 'cl. 4(a), 4(b)'],
    ['C8', 'Any sign of tampering or manipulation (expected: No)', 'cl. 5'],
  ];

  static const String hourlyInstructions =
      'Units: PM in µg/m³. Deviation (%) = (Sensor − BAM) ÷ BAM × 100. Sensor hourly average: mean of all valid per-second / per-minute readings in the same clock hour as the BAM (zeros, negatives and blanks removed). An hour is valid only if ≥75% of readings are present (e.g., 2,700 of 3,600). Mark invalid hours \'INV\'.';

  static const String rmseNote =
      'Root Mean Square Error (RMSE): It tells you how far the sensor readings are from the BAM readings on average, in the same units (µg/m³).';

  static const List<String> dustControls = ['Sprinkling', 'Barricading', 'Covering', 'Tyre wash'];

  // Conclusion option keys
  static const String cCompliant = 'COMPLIANT';
  static const String cNonCompliant = 'NON-COMPLIANT';
  static const String cNonFunctional = 'NON-FUNCTIONAL';
  static const String cInsufficient = 'INSUFFICIENT DATA';
  static const String cProvisional = 'PROVISIONAL';
  static const List<String> conclusionOptions = [
    cCompliant, cNonCompliant, cNonFunctional, cInsufficient, cProvisional
  ];
  static const String provisionalText = 'PROVISIONAL – gravimetric results awaited from NABL lab';

  static const Map<String, ConclusionTemplate> conclusionTemplates = {
    cCompliant: ConclusionTemplate([
      'The micro CAAQMS at Site ', '{site}',
      ' was functional and transmitting to the BMC Central Server. Over ', '{hours}',
      ' valid hours, its readings agreed with the BAM (R² = ', '{r2_10}', ' PM10 / ', '{r2_25}',
      ' PM2.5; mean deviation ', '{dev_10}', '% / ', '{dev_25}',
      '%) and with the RDS/FPS 8-hour values within ', '{grav}',
      '%. No deficiency under the circular was observed. The monitor is classified COMPLIANT.',
    ], {
      'site': 'Site', 'hours': 'Valid hours', 'r2_10': 'R² PM10', 'r2_25': 'R² PM2.5',
      'dev_10': 'Mean dev. PM10 %', 'dev_25': 'Mean dev. PM2.5 %', 'grav': 'Within % (RDS/FPS)',
    }),
    cNonCompliant: ConclusionTemplate([
      'The micro CAAQMS at Site ', '{site}', ' did not meet the criteria: R² for ', '{param}',
      ' was ', '{r2}', ' (below 0.70) and/or deficiency ', '{deficiency}', ' under clause ', '{clause}',
      ' of the circular was observed. The sensor over/under-read the BAM by ', '{dev}',
      '% on average. The monitor is classified NON-COMPLIANT; vendor corrective action and recheck are recommended.',
    ], {
      'site': 'Site', 'param': 'Parameter', 'r2': 'R² value', 'deficiency': 'Deficiency',
      'clause': 'Clause', 'dev': 'Avg. over/under-read %',
    }),
    cNonFunctional: ConclusionTemplate([
      'The micro CAAQMS at Site ', '{site}',
      ' was not functional during the audit (no display / no data on Central Server / monitor absent). Parallel comparison could not be carried out. The monitor is classified NON-FUNCTIONAL; immediate rectification by the vendor is recommended.',
    ], {'site': 'Site'}),
    cInsufficient: ConclusionTemplate([
      'Valid paired data were available for only ', '{valid}', ' of ', '{total}',
      ' hours (<75%). The comparison is not conclusive and the audit is to be repeated.',
    ], {'valid': 'Valid hours', 'total': 'Total hours'}),
  };

  static const String recheckNo = 'No';
  static const String recheckYes = 'Yes – 8-h recheck after vendor compliance';
  static const List<String> recheckOptions = [recheckNo, recheckYes];

  static const List<List<String>> correctiveA = [
    ['a1', 'Recalibrate the sensor / apply correction factor against the reference (BAM) for PM10 / PM2.5.'],
    ['a2', 'Repair or replace the faulty sensor / monitor.'],
    ['a3', 'Clean or replace the inlet, fan or filter; remove dust build-up.'],
    ['a4', 'Restore a stable power supply (dedicated supply / UPS backup).'],
    ['a5', 'Restore real-time data transmission to the BMC Central Server (post-paid SIM / Wi-Fi / internet).'],
    ['a6', 'Repair or replace the LED display (P6 or better) and show live readings – Cl. 4(d).'],
  ];
  static const List<List<String>> correctiveB = [
    ['b1', 'Install the air quality monitor (not installed at site) – Cl. 4(a).'],
    ['b2', 'Install a reference-grade PM10 and PM2.5 analyser (project cost above ₹1,000 crore) – Cl. 4(b).'],
    ['b3', 'Relocate the monitor as per siting criteria (inlet height 3–10 m, open on all sides, away from obstructions, trees and direct sources) – Cl. 4(e).'],
    ['b4', 'Protect the monitor against tampering; restore original settings and data – Cl. 5.'],
    ['b5', 'Any other corrective action.'],
  ];

  static const List<String> signoffRoles = [
    'Audit Engineer, MEEPL',
    'Site Representative (developer / contractor)',
    'Reviewed by Sr. Environmental Engineer, MEEPL',
    "Received by Engineer's Representative, BMC",
  ];
  static const String signoffNote =
      'Signatures of site / vendor representatives confirm attendance and recorded facts only.';
  static const List<String> classificationRules = [
    'Non-Functional – monitor not working or no data.',
    'Non-Compliant – R² ≤ 0.70 for PM10 or PM2.5, or any deficiency in Section C.',
    'Compliant – R² > 0.70 for both and no deficiency.',
    'Recheck – deviation > 50% in ≥ 75% of hours on an 8-hour audit (tender scope 3(v)).',
  ];

  static const List<SectionInfo> sections = [
    SectionInfo('A', 'Site and Monitoring Details',
        'Site identity, monitor details, weather, audit type, monitoring window and team.'),
    SectionInfo('B', 'Reference Instruments Used',
        'Reference instruments with make / model, serial number and last calibration date.'),
    SectionInfo('C', 'Compliance Checks',
        'Checks against BMC Circular DMC/Env. & CC/1184 dt. 30.12.2025.'),
    SectionInfo('D', 'Hourly Comparison – Micro CAAQMS vs BAM, with Meteorology',
        'Hour-by-hour sensor vs BAM readings, deviation and meteorology.'),
    SectionInfo('E', '8-Hour Comparison with Gravimetric Reference',
        'Applies to 8-hour audits only: sensor and BAM against gravimetric (NABL).'),
    SectionInfo('F', 'Statistical Summary',
        'Statistical Summary (paired hourly values) against the documented criteria.'),
    SectionInfo('G', 'Meteorological Summary', 'Temperature and relative humidity summary.'),
    SectionInfo('H', 'Site Observations',
        'Construction activities, dust control, interruptions, photographs and other observations.'),
    SectionInfo('I', 'Conclusion', 'Classification, recheck recommendation and corrective actions.'),
    SectionInfo('J', 'Sign-Off and Submission',
        'Signatures of the four roles and classification rules.'),
  ];
}
