/// SECTION F – STATISTICAL SUMMARY
/// Digital implementation of Format D-01, Section F.
library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_section_header.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_table.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_text_field.dart';

class SectionFStatisticalSummary extends StatelessWidget {
  const SectionFStatisticalSummary({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<DailyDatasheetController>();
    return GetBuilder<DailyDatasheetController>(
      id: 'section',
      builder: (_) {
        final a = c.audit;
        final f = a.statistical;
        final v = c.validation;
        final need = v.requiredValidHours(a);
        final total = a.site.hourCount;
        final calc10 = v.validPairs(a, pm10: true);
        final calc25 = v.validPairs(a, pm10: false);

        Widget input(String k, String init, void Function(String) set) => FormTextField.numeric(
              key: ValueKey('${k}_${c.formVersion}'),
              label: '',
              initialValue: init,
              onChanged: (x) {
                set(x);
                c.changed();
              },
            );

        Widget meets(bool? m10, bool? m25) => Row(mainAxisSize: MainAxisSize.min, children: [
              _icon(m10), const Text(' / '), _icon(m25),
            ]);

        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          FormSectionHeader(index: 5, complete: c.isComplete(5)),
          const SizedBox(height: AppSizes.smMd),
          Text('Statistical Summary (paired hourly values)', style: AppTextStyles.h3),
          const SizedBox(height: AppSizes.cardRadiusSm),
          FormTable(
            headers: const ['Statistic', 'PM10', 'PM2.5', 'Criterion', 'Meets? (PM10 / PM2.5)'],
            widths: const [190, 110, 110, 150, 150],
            rows: [
              [
                const CellText('Valid paired hours (n)', bold: true),
                input('n10', f.nPm10, (x) => f.nPm10 = x),
                input('n25', f.nPm25, (x) => f.nPm25 = x),
                CellText('≥75% of hours (3/4 or 6/8) → ≥ $need of $total'),
                meets(v.meetsN(a, f.nPm10), v.meetsN(a, f.nPm25)),
              ],
              [
                const CellText('Coefficient of determination (R²)', bold: true),
                input('r10', f.r2Pm10, (x) => f.r2Pm10 = x),
                input('r25', f.r2Pm25, (x) => f.r2Pm25 = x),
                const CellText('> 0.70'),
                meets(v.meetsR2(f.r2Pm10), v.meetsR2(f.r2Pm25)),
              ],
              [
                const CellText('Mean bias, sensor − BAM (µg/m³)', bold: true),
                input('b10', f.biasPm10, (x) => f.biasPm10 = x),
                input('b25', f.biasPm25, (x) => f.biasPm25 = x),
                const CellText('Report'),
                meets(double.tryParse(f.biasPm10.trim()) == null ? null : true,
                    double.tryParse(f.biasPm25.trim()) == null ? null : true),
              ],
              [
                const CellText('RMSE (µg/m³)', bold: true),
                input('m10', f.rmsePm10, (x) => f.rmsePm10 = x),
                input('m25', f.rmsePm25, (x) => f.rmsePm25 = x),
                const CellText('Report'),
                meets(double.tryParse(f.rmsePm10.trim()) == null ? null : true,
                    double.tryParse(f.rmsePm25.trim()) == null ? null : true),
              ],
            ],
          ),
          const SizedBox(height: AppSizes.sm),
          Row(children: const [
            Icon(Iconsax.tick_circle5, size: AppSizes.iconSm, color: AppColors.success), Text(' meets   '),
            Icon(Iconsax.close_circle5, size: AppSizes.iconSm, color: AppColors.error), Text(' does not meet   '),
            Icon(Iconsax.minus_cirlce, size: AppSizes.iconSm, color: AppColors.textSecondary), Text(' not entered'),
          ]),
          const InfoBanner(AppConstants.rmseNote),
          InfoBanner(
            'All values above are entered manually; nothing is calculated for you. For reference, Section D currently has $calc10 valid PM10 pair(s) and $calc25 valid PM2.5 pair(s) of $total hours (entered data, not INV).',
            icon: Iconsax.note_2,
          ),
          const SizedBox(height: AppSizes.lg),
        ]);
      },
    );
  }

  static Widget _icon(bool? m) {
    if (m == null) return const Icon(Iconsax.minus_cirlce, size: AppSizes.iconMdSm, color: AppColors.textSecondary);
    return Icon(m ? Iconsax.tick_circle5 : Iconsax.close_circle5, size: AppSizes.iconMdSm, color: m ? AppColors.success : AppColors.error);
  }
}
