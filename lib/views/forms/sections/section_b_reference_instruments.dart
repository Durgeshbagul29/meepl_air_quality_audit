/// SECTION B – REFERENCE INSTRUMENTS USED
/// Digital implementation of Format D-01, Section B.
library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/utils/formatters/date_time_utils.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_section_header.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_table.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_text_field.dart';

class SectionBReferenceInstruments extends StatelessWidget {
  const SectionBReferenceInstruments({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<DailyDatasheetController>();
    return GetBuilder<DailyDatasheetController>(
      id: 'section',
      builder: (_) {
        final a = c.audit;
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          FormSectionHeader(index: 1, complete: c.isComplete(1)),
          const SizedBox(height: AppSizes.borderRadiusXl),
          if (!a.site.is8h && a.site.auditType.isNotEmpty)
            const InfoBanner('4-h BAM-only audit: RDS (PM10) and FPS (PM2.5) rows are optional; BAM analyser and Weather station are required.'),
          const SizedBox(height: AppSizes.smMd),
          FormTable(
            headers: const ['Instrument', 'Make / Model', 'Serial No.', 'Last Calibration Date'],
            widths: const [150, 200, 170, 180],
            rows: [
              for (final i in a.instruments)
                [
                  CellText(i.instrument, bold: true),
                  FormTextField(
                    key: ValueKey('mm_${i.instrument}_${c.formVersion}'),
                    label: 'Make / Model',
                    initialValue: i.makeModel,
                    onChanged: (v) {
                      i.makeModel = v;
                      c.touch();
                    },
                  ),
                  FormTextField(
                    key: ValueKey('sn_${i.instrument}_${c.formVersion}'),
                    label: 'Serial No.',
                    initialValue: i.serialNo,
                    onChanged: (v) {
                      i.serialNo = v;
                      c.touch();
                    },
                  ),
                  InkWell(
                    onTap: () async {
                      final d = await showDatePicker(
                        context: context,
                        initialDate: i.lastCalibration ?? DateTime.now(),
                        firstDate: DateTime(2015),
                        lastDate: DateTime(2035),
                      );
                      if (d != null) {
                        i.lastCalibration = d;
                        c.changed();
                      }
                    },
                    child: Container(
                      height: AppSizes.minTouchTarget,
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.symmetric(horizontal: AppSizes.cardRadiusSm),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.border),
                        borderRadius: BorderRadius.circular(AppSizes.inputFieldRadius),
                      ),
                      child: Row(children: [
                        const Icon(Iconsax.calendar, size: AppSizes.iconSm),
                        const SizedBox(width: AppSizes.sm),
                        Text(i.lastCalibration == null ? 'Select date' : DateTimeUtils.formatDate(i.lastCalibration)),
                      ]),
                    ),
                  ),
                ],
            ],
          ),
          const SizedBox(height: AppSizes.sm),
          const Text('Scroll the table sideways on small screens.', style: TextStyle(fontSize: AppSizes.fontSizeCaptionSm, color: AppColors.textSecondary)),
          const SizedBox(height: AppSizes.lg),
        ]);
      },
    );
  }
}
