# MEEPL Air Quality Audit – Flutter UI (UI-only phase)

Digital version of **Format D-01 – Daily Site Monitoring Datasheet** for *Third Party Auditing of the Performance of Sensor-based Air Quality Monitors installed at Construction Sites in Mumbai – BMC* (MAHABAL ENVIRO ENGINEERS PVT. LTD.).

> All records are **sample data held in memory**. Nothing is stored permanently or sent anywhere. Only signature PNG files are written to the device.

## Quick start
```bash
cd meepl_air_quality_audit
flutter create --platforms=android --project-name meepl_air_quality_audit .   # generates android/ (one time; keeps lib/ and pubspec.yaml)
flutter pub get
flutter analyze
flutter run
```
Requirements: Flutter 3.22+ (Dart 3.3+). `google_fonts` downloads Inter at runtime; offline it falls back to the system font.

## Packages
get (state, DI, navigation), google_fonts, intl, image, signature, path_provider, shimmer, flutter_svg.

## Architecture (MVC)
- `models/` data classes only · `views/` UI · `controllers/` GetX state · `services/` mock data, validation, PNG/file handling · `widgets/` shared components · `data/mock_data.dart` sample records · `app/` theme, routes, bindings.

## Datasheet sections and files (`lib/views/forms/sections/`)
| Section | File |
|---|---|
| A – Site and Monitoring Details | section_a_site_details.dart |
| B – Reference Instruments Used | section_b_reference_instruments.dart |
| C – Compliance Checks | section_c_compliance_checks.dart |
| D – Hourly Comparison – Micro CAAQMS vs BAM, with Meteorology | section_d_hourly_comparison.dart |
| E – 8-Hour Comparison with Gravimetric Reference | section_e_gravimetric_comparison.dart |
| F – Statistical Summary | section_f_statistical_summary.dart |
| G – Meteorological Summary | section_g_meteorological_summary.dart |
| H – Site Observations | section_h_site_observations.dart |
| I – Conclusion | section_i_conclusion.dart |
| J – Sign-Off and Submission | section_j_signoff.dart |

Audit type logic: 4-h → 4 hourly rows, Section E "Not Applicable"; 8-h and Recheck → 8 rows, Section E enabled. Values are never erased when the type changes.

## Calculations implemented
Only documented rules: Section C deficiency count (No in C1–C7, Yes in C8; unanswered ≠ deficiency); Section D deviation `(Sensor − BAM) ÷ BAM × 100` (blank/zero BAM → "—"); Section F criteria display (n ≥ 75% of hours, R² > 0.70). Section E percentages and Section F statistics are **entered manually**. Section I shows an *indicative* classification only when data are complete; the selection is always the user's.

## Signature workflow (PNG files, no text encoding)
`Signature pad → raw image bytes → SignatureImageService (image package decode/validate/encodePng) → LocalFileService writes .png in <app documents>/signatures → path stored in SignoffModel.signatureImagePath → Image.file()`.
Four independent roles, unique filenames, empty signatures rejected, replaced/cleared files deleted, missing files handled safely.

## Mock saving
GetX + in-memory list (`MockDataService`). Save Draft, continue, edit, delete draft, details, report preview and mock submit all work during the session. Leaving the form auto-saves edits as a draft in memory.

## Limitations
No backend, auth, cloud, PDF generation (report preview is on-screen, page breaks approximate), camera/gallery (photo attachments are placeholders). Models have no full JSON serialization yet. Light theme only.

## Future integration points
Replace `MockDataService` with a repository (REST + local DB), add model `toJson/fromJson`, auth service, image picker + file storage for photos, PDF export from the report preview, sync service.
