/// SECTION H – SITE OBSERVATIONS
/// Digital implementation of Format D-01, Section H.
library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/common/widgets/buttons/common_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_checkbox.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_section_header.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_text_field.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/image_preview_widget.dart';

class SectionHSiteObservations extends StatelessWidget {
  const SectionHSiteObservations({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<DailyDatasheetController>();
    return GetBuilder<DailyDatasheetController>(
      id: 'section',
      builder: (_) {
        final o = c.audit.observation;
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          FormSectionHeader(index: 7, complete: c.isComplete(7)),
          const SizedBox(height: 14),
          FormTextField(
            label: 'Construction activities during monitoring',
            required: true,
            maxLines: 5,
            minLines: 3,
            initialValue: o.activities,
            onChanged: (x) {
              o.activities = x;
              c.touch();
            },
          ),
          const SubHeading('Dust control measures observed'),
          for (final d in AppConstants.dustControls)
            FormCheckbox(
              label: d,
              value: o.dustControls.contains(d),
              onChanged: (on) {
                on ? o.dustControls.add(d) : o.dustControls.remove(d);
                c.changed();
              },
            ),
          const SizedBox(height: 10),
          FormTextField(
            label: 'Interruptions (power, rain, access) with time',
            maxLines: 4,
            minLines: 2,
            initialValue: o.interruptions,
            onChanged: (x) {
              o.interruptions = x;
              c.touch();
            },
          ),
          const SizedBox(height: 12),
          FieldGrid(children: [
            FormTextField(
              label: 'Photographs taken (numbers)',
              required: true,
              initialValue: o.photoNumbers,
              onChanged: (x) {
                o.photoNumbers = x;
                c.touch();
              },
            ),
            FormTextField(
              label: 'Raw data file name',
              initialValue: o.rawDataFile,
              onChanged: (x) {
                o.rawDataFile = x;
                c.touch();
              },
            ),
          ]),
          const SizedBox(height: 12),
          FormTextField(
            label: 'Any other observation',
            maxLines: 4,
            minLines: 2,
            initialValue: o.other,
            onChanged: (x) {
              o.other = x;
              c.touch();
            },
          ),
          const SubHeading('Attachments'),
          const InfoBanner('UI-only phase: photo attachments are placeholders (no camera / gallery access). Real image files would be stored as files and paths, never as encoded text.'),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: CommonButton(label: 'Add photo placeholder', icon: Iconsax.gallery_add, secondary: true, onPressed: c.addPlaceholderPhoto),
          ),
          const SizedBox(height: 10),
          if (o.attachments.isEmpty)
            const Text('No attachments added.', style: TextStyle(color: AppColors.textSecondary))
          else
            Wrap(spacing: 10, runSpacing: 10, children: [
              for (final a in o.attachments)
                SizedBox(
                  width: 150,
                  child: CommonCard(
                    padding: const EdgeInsets.all(8),
                    child: Column(children: [
                      const ImagePreviewWidget(path: null, height: 70, placeholderText: 'Mock preview'),
                      const SizedBox(height: 6),
                      Text(a.label, style: AppTextStyles.caption, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis),
                      IconButton(
                        tooltip: 'Remove',
                        onPressed: () => c.removeAttachment(a.id),
                        icon: const Icon(Iconsax.trash, color: AppColors.error),
                      ),
                    ]),
                  ),
                ),
            ]),
          const SizedBox(height: 24),
        ]);
      },
    );
  }
}
