/// SECTION G – METEOROLOGICAL SUMMARY
/// Digital implementation of Format D-01, Section G.
library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_section_header.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_table.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_text_field.dart';

class SectionGMeteorologicalSummary extends StatelessWidget {
  const SectionGMeteorologicalSummary({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<DailyDatasheetController>();
    return GetBuilder<DailyDatasheetController>(
      id: 'section',
      builder: (_) {
        final m = c.audit.meteorological;
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          FormSectionHeader(index: 6, complete: c.isComplete(6)),
          const SizedBox(height: AppSizes.borderRadiusXl),
          FormTable(
            headers: const ['Parameter', 'Minimum', 'Maximum', 'Average', 'Remarks'],
            widths: const [170, 100, 100, 100, 200],
            rows: [
              for (final r in m.rows)
                [
                  CellText(r.parameter, bold: true),
                  FormTextField.numeric(
                    key: ValueKey('${r.parameter}_min_${c.formVersion}'),
                    label: '',
                    initialValue: r.min,
                    onChanged: (x) {
                      r.min = x;
                      c.changed();
                    },
                  ),
                  FormTextField.numeric(
                    key: ValueKey('${r.parameter}_max_${c.formVersion}'),
                    label: '',
                    initialValue: r.max,
                    onChanged: (x) {
                      r.max = x;
                      c.changed();
                    },
                  ),
                  FormTextField.numeric(
                    key: ValueKey('${r.parameter}_avg_${c.formVersion}'),
                    label: '',
                    initialValue: r.avg,
                    onChanged: (x) {
                      r.avg = x;
                      c.changed();
                    },
                  ),
                  FormTextField(
                    key: ValueKey('${r.parameter}_rm_${c.formVersion}'),
                    label: '',
                    initialValue: r.remarks,
                    onChanged: (x) {
                      r.remarks = x;
                      c.touch();
                    },
                  ),
                ],
            ],
          ),
          const SizedBox(height: AppSizes.lg),
        ]);
      },
    );
  }
}
