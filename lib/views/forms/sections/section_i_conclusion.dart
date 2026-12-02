/// SECTION I – CONCLUSION
/// Digital implementation of Format D-01, Section I.
library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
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
                ? 'Incomplete data: Section C and the R² values in Section F are needed before an indicative classification can be shown. Choose the conclusion that applies.'
                : 'Indicative check from entered data (per classification rules): $adv. The final selection is yours.',
            color: adv == null ? AppColors.warning : AppColors.primary,
            icon: adv == null ? Iconsax.warning_2 : Iconsax.lamp_on,
          ),
          const SizedBox(height: 12),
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
          const SizedBox(height: 8),
          Text('B. Installation and siting', style: AppTextStyles.bodyBold),
          for (final i in AppConstants.correctiveB) _corr(c, i[0], i[1]),
          if (con.corrective.contains('b5')) ...[
            const SizedBox(height: 8),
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
          const SizedBox(height: 24),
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
    final selected = con.selected == option;
    final tpl = AppConstants.conclusionTemplates[option];
    final isProv = option == AppConstants.cProvisional;
    final palette = AppColors.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: selected ? palette.primary : AppColors.border, width: selected ? 2 : 1),
      ),
      child: CommonCard(
        color: selected ? palette.primaryLight : Colors.white,
        onTap: () => c.selectConclusion(option),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(selected ? Iconsax.record_circle5 : Iconsax.record,
                color: selected ? palette.primary : AppColors.textSecondary),
            const SizedBox(width: 10),
            Expanded(
              child: Text(isProv ? AppConstants.provisionalText : option, style: AppTextStyles.h3),
            ),
          ]),
          if (isProv)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text('Source classification only – no additional paragraph is defined for this option.',
                  style: AppTextStyles.caption),
            )
          else if (tpl != null) ...[
            const SizedBox(height: 10),
            Text(SectionIConclusion.render(option, con.values[option] ?? {}),
                style: const TextStyle(fontSize: 13.5, height: 1.45)),
            if (selected) ...[
              const SizedBox(height: 12),
              FieldGrid(children: [
                for (final e in tpl.labels.entries)
                  FormTextField(
                    key: ValueKey('c_${option}_${e.key}_${c.formVersion}'),
                    label: e.value,
                    initialValue: con.valueOf(option, e.key),
                    onChanged: (x) {
                      con.setValue(option, e.key, x);
                      c.changed();
                    },
                  ),
              ]),
            ] else
              const Padding(
                padding: EdgeInsets.only(top: 6),
                child: Text('Tap to select and edit values', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              ),
          ],
        ]),
      ),
    );
  }
}
