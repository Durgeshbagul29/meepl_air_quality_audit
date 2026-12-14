/// SECTION C – HOURLY COMPARISON – MICRO CAAQMS VS BAM, WITH METEOROLOGY
/// Digital implementation of Format D-01, Section C.
library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/models/sc_hourly_reading_model.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/common/widgets/buttons/common_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_checkbox.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_section_header.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_table.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_text_field.dart';

class SectionCHourlyComparison extends StatelessWidget {
  const SectionCHourlyComparison({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<DailyDatasheetController>();
    return GetBuilder<DailyDatasheetController>(
      id: 'section',
      builder: (_) {
        final a = c.audit;
        final v = c.validation;
        final n = a.site.hourCount;
        final rows = a.hourly.take(n).toList();
        String f(double? d) => v.fmt(d);
        String avg(String Function(dynamic) pick) => f(v.average(a, pick));
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          FormSectionHeader(
            index: 2,
            complete: c.isComplete(2),
            trailingNote: a.site.auditType.isEmpty
                ? 'Select the audit type in Section A (showing 8 rows)'
                : '${a.site.auditType}: $n hourly rows',
          ),
          const InfoBanner(AppConstants.hourlyInstructions),
          const SizedBox(height: AppSizes.cardRadiusSm),
          Align(
            alignment: Alignment.centerLeft,
            child: CommonButton(
              label: 'Fill time slots from window',
              icon: Iconsax.clock,
              secondary: true,
              onPressed: c.fillTimeSlots,
            ),
          ),
          const SizedBox(height: AppSizes.smMd),
          for (final r in rows) _HourCard(row: r, version: c.formVersion),
          const SubHeading('Summary table (read-only, calculated)'),
          FormTable(
            headers: const [
              'Hour', 'Time slot', 'Sensor PM10', 'BAM PM10', 'Dev. PM10 (%)', 'Sensor PM2.5', 'BAM PM2.5',
              'Dev. PM2.5 (%)', 'Temp (°C)', 'RH (%)', 'WS (m/s)', 'WD (from)', 'Site activity / remarks',
            ],
            widths: const [52, 100, 84, 84, 90, 90, 84, 96, 76, 64, 72, 76, 170],
            highlightLast: true,
            rows: [
              for (final r in rows)
                [
                  CellText('${r.hour}'),
                  CellText(r.timeSlot.isEmpty ? '—' : r.timeSlot),
                  CellText(r.invalid ? 'INV' : _t(r.sensorPm10)),
                  CellText(r.invalid ? 'INV' : _t(r.bamPm10)),
                  CellText(r.invalid ? 'INV' : f(v.deviation(r.sensorPm10, r.bamPm10)), bold: true),
                  CellText(r.invalid ? 'INV' : _t(r.sensorPm25)),
                  CellText(r.invalid ? 'INV' : _t(r.bamPm25)),
                  CellText(r.invalid ? 'INV' : f(v.deviation(r.sensorPm25, r.bamPm25)), bold: true),
                  CellText(_t(r.temperature)),
                  CellText(_t(r.rh)),
                  CellText(_t(r.ws)),
                  CellText(_t(r.wd)),
                  CellText(_t(r.remarks)),
                ],
              [
                const CellText('Avg', bold: true),
                const CellText('Average'),
                CellText(avg((r) => r.sensorPm10)),
                CellText(avg((r) => r.bamPm10)),
                CellText(f(v.averageDeviation(a, pm10: true)), bold: true),
                CellText(avg((r) => r.sensorPm25)),
                CellText(avg((r) => r.bamPm25)),
                CellText(f(v.averageDeviation(a, pm10: false)), bold: true),
                CellText(avg((r) => r.temperature)),
                CellText(avg((r) => r.rh)),
                CellText(avg((r) => r.ws)),
                const CellText('—'),
                const CellText('—'),
              ],
            ],
          ),
          const SizedBox(height: AppSizes.xsSm),
          const Text(
            'Average row = mean of valid (non-INV) entered values; average deviation = mean of the valid hourly deviations. "—" means not available (missing value or BAM = 0).',
            style: TextStyle(fontSize: AppSizes.fontSizeCaptionSm, color: AppColors.textSecondary),
          ),
          const SizedBox(height: AppSizes.lg),
        ]);
      },
    );
  }

  static String _t(String s) => s.trim().isEmpty ? '—' : s;
}

class _HourCard extends StatelessWidget {
  const _HourCard({required this.row, required this.version});
  final HourlyReadingModel row;
  final int version;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<DailyDatasheetController>();
    final v = c.validation;
    final d10 = row.invalid ? 'INV' : v.fmt(v.deviation(row.sensorPm10, row.bamPm10));
    final d25 = row.invalid ? 'INV' : v.fmt(v.deviation(row.sensorPm25, row.bamPm25));
    String k(String n) => 'h${row.hour}_${n}_$version';

    Widget field(String name, String label, String init, void Function(String) set, {String? suffix, bool text = false}) {
      final w = text
          ? FormTextField(key: ValueKey(k(name)), label: label, initialValue: init, onChanged: (x) { set(x); c.touch(); })
          : FormTextField.numeric(
              key: ValueKey(k(name)),
              label: label,
              suffixText: suffix,
              initialValue: init,
              onChanged: (x) {
                set(x);
                c.changed();
              },
            );
      return w;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.smMd),
      child: CommonCard(
        color: row.invalid ? AppColors.background : Colors.white,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            CircleAvatar(
              radius: AppSizes.borderRadiusXl,
              backgroundColor: AppColors.of(context).primaryLight,
              child: Text('${row.hour}', style: TextStyle(color: AppColors.of(context).primary, fontWeight: FontWeight.w700)),
            ),
            const SizedBox(width: AppSizes.cardRadiusSm),
            Text('Hour ${row.hour}', style: AppTextStyles.h3),
            const Spacer(),
            if (row.invalid)
              const Text('INV', style: TextStyle(color: AppColors.error, fontWeight: FontWeight.w700)),
          ]),
          const SizedBox(height: AppSizes.cardRadiusSm),
          FormTextField(
            key: ValueKey(k('slot')),
            label: 'Time slot',
            hint: '09:00–10:00',
            initialValue: row.timeSlot,
            onChanged: (x) {
              row.timeSlot = x;
              c.touch();
            },
          ),
          const SizedBox(height: AppSizes.xs),
          FormCheckbox(
            label: 'Mark hour invalid (INV) – fewer than 75% valid readings',
            value: row.invalid,
            onChanged: (x) {
              row.invalid = x;
              c.changed();
            },
          ),
          FieldGrid(columns: 2, children: [
            field('sp10', 'Sensor PM10 hourly avg', row.sensorPm10, (x) => row.sensorPm10 = x),
            field('bp10', 'BAM PM10', row.bamPm10, (x) => row.bamPm10 = x),
          ]),
          _dev('Deviation PM10 (%)', d10),
          const SizedBox(height: AppSizes.cardRadiusSm),
          FieldGrid(columns: 2, children: [
            field('sp25', 'Sensor PM2.5 hourly avg', row.sensorPm25, (x) => row.sensorPm25 = x),
            field('bp25', 'BAM PM2.5', row.bamPm25, (x) => row.bamPm25 = x),
          ]),
          _dev('Deviation PM2.5 (%)', d25),
          const SizedBox(height: AppSizes.cardRadiusSm),
          FieldGrid(columns: 2, children: [
            field('t', 'Temperature (°C)', row.temperature, (x) => row.temperature = x),
            field('rh', 'RH (%)', row.rh, (x) => row.rh = x),
            field('ws', 'WS (m/s)', row.ws, (x) => row.ws = x),
            field('wd', 'WD (from)', row.wd, (x) => row.wd = x, text: true),
          ]),
          const SizedBox(height: AppSizes.cardRadiusSm),
          FormTextField(
            key: ValueKey(k('rm')),
            label: 'Site activity / remarks',
            maxLines: 2,
            initialValue: row.remarks,
            onChanged: (x) {
              row.remarks = x;
              c.touch();
            },
          ),
        ]),
      ),
    );
  }

  Widget _dev(String label, String value) => Builder(
        builder: (context) => Padding(
          padding: const EdgeInsets.only(top: AppSizes.sm),
          child: Row(children: [
            Text('$label: ', style: AppTextStyles.caption),
            Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: AppColors.of(context).primaryDark,
              ),
            ),
          ]),
        ),
      );
}
