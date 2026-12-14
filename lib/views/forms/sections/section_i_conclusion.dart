/// SECTION I – CONCLUSION
/// Digital implementation of Format D-01, Section I.
library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_checkbox.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_radio_group.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_section_header.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_text_field.dart';

class SectionIConclusion extends StatelessWidget {
  const SectionIConclusion({super.key});

  /// Fills the template with entered values; blanks stay as ______.
  static String render(String option, Map<String, String> values) {
    final t = AppConstants.conclusionTemplates[option];
    if (t == null) return AppConstants.provisionalText;
    final b = StringBuffer();
    for (final s in t.segments) {
      if (s.startsWith('{') && s.endsWith('}')) {
        final v = (values[s.substring(1, s.length - 1)] ?? '').trim();
        b.write(v.isEmpty ? '______' : v);
      } else {
        b.write(s);
      }
    }
    return b.toString();
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.find<DailyDatasheetController>();
    return GetBuilder<DailyDatasheetController>(
      id: 'section',
      builder: (_) {
        final a = c.audit;
        final con = a.conclusion;
        final adv = c.validation.advisoryClassification(a);
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          FormSectionHeader(index: 8, complete: c.isComplete(8)),
          InfoBanner(
            adv == null
                ? 'Incomplete data: Section C and the R² values in Section F are needed before an indicative classification can be shown. Conclusion classification is fetched from the backend (read-only).'
                : 'Indicative check from entered data (per classification rules): $adv. Final classification is fetched from the backend (read-only).',
            color: adv == null ? AppColors.warning : AppColors.primary,
            icon: adv == null ? Iconsax.warning_2 : Iconsax.lamp_on,
          ),
          const SizedBox(height: AppSizes.smMd),
          for (final opt in AppConstants.conclusionOptions) _OptionCard(option: opt),
          const SubHeading('Recheck recommended'),
          FormRadioGroup(
            label: 'Recheck recommended',
            required: true,
            vertical: true,
            options: AppConstants.recheckOptions,
            value: con.recheck,
            onChanged: (v) {
              con.recheck = v;
              c.changed();
            },
          ),
          const SubHeading('Corrective action required'),
          Text('A. Monitor performance and data', style: AppTextStyles.bodyBold),
          for (final i in AppConstants.correctiveA) _corr(c, i[0], i[1]),
          const SizedBox(height: AppSizes.sm),
          Text('B. Installation and siting', style: AppTextStyles.bodyBold),
          for (final i in AppConstants.correctiveB) _corr(c, i[0], i[1]),
          if (con.corrective.contains('b5')) ...[
            const SizedBox(height: AppSizes.sm),
            FormTextField(
              label: 'Other corrective action – details',
              maxLines: 3,
              minLines: 2,
              initialValue: con.otherCorrective,
              onChanged: (x) {
                con.otherCorrective = x;
                c.touch();
              },
            ),
          ],
          const SizedBox(height: AppSizes.lg),
        ]);
      },
    );
  }

  Widget _corr(DailyDatasheetController c, String id, String text) {
    final con = c.audit.conclusion;
    return FormCheckbox(
      label: text,
      value: con.corrective.contains(id),
      onChanged: (on) {
        on ? con.corrective.add(id) : con.corrective.remove(id);
        c.changed();
      },
    );
  }
}

class _OptionCard extends StatelessWidget {
  const _OptionCard({required this.option});
  final String option;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<DailyDatasheetController>();
    final con = c.audit.conclusion;
    final tpl = AppConstants.conclusionTemplates[option];
    final isProv = option == AppConstants.cProvisional;
    return CommonCard(
      margin: const EdgeInsets.only(bottom: AppSizes.smMd),
      color: Colors.white,
      borderColor: AppColors.border,
      borderWidth: AppSizes.borderWidth,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(
          isProv ? AppConstants.provisionalText : option,
          style: AppTextStyles.h3.copyWith(color: Colors.black),
        ),
        if (isProv)
          const Padding(
            padding: EdgeInsets.only(top: AppSizes.sm),
            child: Text(
              'Source classification only – no additional paragraph is defined for this option.',
              style: TextStyle(fontSize: AppSizes.fontSizeXs, color: Colors.black87),
            ),
          )
        else if (tpl != null) ...[
          const SizedBox(height: AppSizes.cardRadiusSm),
          Text.rich(
            TextSpan(
              style: const TextStyle(
                fontSize: AppSizes.fontSizeSm,
                height: 1.5,
                color: Colors.black,
              ),
              children: [
                for (final s in tpl.segments)
                  if (s.startsWith('{') && s.endsWith('}'))
                    TextSpan(
                      text: () {
                        final v = (con.values[option]?[s.substring(1, s.length - 1)] ?? '').trim();
                        return v.isEmpty ? '______' : v;
                      }(),
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    )
                  else
                    TextSpan(text: s),
              ],
            ),
          ),
        ],
      ]),
    );
  }
}
