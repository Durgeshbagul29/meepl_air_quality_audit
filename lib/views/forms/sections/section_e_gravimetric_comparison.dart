/// SECTION E – 8-HOUR COMPARISON WITH GRAVIMETRIC REFERENCE
/// Digital implementation of Format D-01, Section E.
library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_checkbox.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_section_header.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_table.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_text_field.dart';

class SectionEGravimetricComparison extends StatelessWidget {
  const SectionEGravimetricComparison({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<DailyDatasheetController>();
    return GetBuilder<DailyDatasheetController>(
      id: 'section',
      builder: (_) {
        final a = c.audit;
        final g = a.gravimetric;
        final applicable = a.site.is8h;
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          FormSectionHeader(index: 4, complete: c.isComplete(4), trailingNote: applicable ? null : 'Not Applicable for this audit type'),
          const SizedBox(height: AppSizes.borderRadiusXl),
          if (!applicable)
            CommonCard(
              color: AppColors.background,
              child: Column(children: [
                const Icon(Iconsax.forbidden_2, size: AppSizes.iconXl, color: AppColors.textSecondary),
                const SizedBox(height: AppSizes.sm),
                Text('Not Applicable', style: AppTextStyles.h2),
                const SizedBox(height: AppSizes.xsSm),
                Text(
                  a.site.auditType.isEmpty
                      ? 'Select the audit type in Section A. This section applies to 8-hour audits only.'
                      : 'This section applies to 8-hour audits only. The current audit type is "${a.site.auditType}" (BAM-only). Any values entered earlier are kept and will reappear if you switch to an 8-hour audit.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.caption,
                ),
              ]),
            )
          else ...[
            FormTable(
              headers: const [
                'Parameter', 'Sensor 8-h average', 'BAM 8-h average', 'Gravimetric 8-h value',
                'Sensor vs gravimetric (%)', 'BAM vs gravimetric (%)',
              ],
              widths: const [120, 130, 130, 140, 150, 150],
              rows: [
                for (final r in g.rows)
                  [
                    CellText(r.parameter, bold: true),
                    _n('${r.parameter}_s', r.sensorAvg, (x) => r.sensorAvg = x, c),
                    _n('${r.parameter}_b', r.bamAvg, (x) => r.bamAvg = x, c),
                    _n('${r.parameter}_g', r.gravimetric, (x) => r.gravimetric = x, c),
                    _n('${r.parameter}_sp', r.sensorVsGravPct, (x) => r.sensorVsGravPct = x, c),
                    _n('${r.parameter}_bp', r.bamVsGravPct, (x) => r.bamVsGravPct = x, c),
                  ],
              ],
            ),
            const SizedBox(height: AppSizes.xsSm),
            const Text('Percent columns are entered manually (no formula is given in the source for this table). Scroll sideways on small screens.',
                style: TextStyle(fontSize: AppSizes.fontSizeCaptionSm, color: AppColors.textSecondary)),
            const SubHeading('Laboratory reference'),
            FormTextField(
              label: 'NABL report number',
              initialValue: g.nablReportNo,
              onChanged: (x) {
                g.nablReportNo = x;
                c.changed();
              },
            ),
            const SizedBox(height: AppSizes.xsSm),
            FormCheckbox(label: 'Results entered', value: g.resultsEntered, onChanged: (x) { g.resultsEntered = x; c.changed(); }),
            FormCheckbox(label: 'PROVISIONAL – gravimetric awaited', value: g.provisional, onChanged: (x) { g.provisional = x; c.changed(); }),
            FormCheckbox(label: 'Not applicable (BAM-only)', value: g.notApplicable, onChanged: (x) { g.notApplicable = x; c.changed(); }),
          ],
          const SizedBox(height: AppSizes.lg),
        ]);
      },
    );
  }

  Widget _n(String key, String init, void Function(String) set, DailyDatasheetController c) =>
      FormTextField.numeric(
        key: ValueKey('${key}_${c.formVersion}'),
        label: '',
        initialValue: init,
        onChanged: (x) {
          set(x);
          c.changed();
        },
      );
}
