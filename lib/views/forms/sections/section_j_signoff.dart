/// SECTION J – SIGN-OFF AND SUBMISSION
/// Digital implementation of Format D-01, Section J.
library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_section_header.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/signature_capture_widget.dart';

class SectionJSignoff extends StatelessWidget {
  const SectionJSignoff({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<DailyDatasheetController>();
    return GetBuilder<DailyDatasheetController>(
      id: 'section',
      builder: (_) {
        final a = c.audit;
        final signed = a.signoffs.where((s) => s.isSigned).length;
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          FormSectionHeader(index: 9, complete: c.isComplete(9), trailingNote: '$signed of ${a.signoffs.length} signed'),
          const SizedBox(height: 14),
          for (var i = 0; i < a.signoffs.length; i++)
            SignatureCaptureWidget(key: ValueKey('so_${i}_${c.formVersion}'), index: i, signoff: a.signoffs[i]),
          const InfoBanner(AppConstants.signoffNote, icon: Iconsax.shield_tick),
          const SubHeading('Classification rules (source)'),
          for (final r in AppConstants.classificationRules)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Padding(padding: const EdgeInsets.only(top: 6, right: 8), child: Icon(Iconsax.record5, size: 6, color: AppColors.of(context).primary)),
                Expanded(child: Text(r, style: AppTextStyles.body)),
              ]),
            ),
          const SizedBox(height: 24),
        ]);
      },
    );
  }
}
