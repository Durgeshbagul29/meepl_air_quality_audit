/// SECTION F – SITE OBSERVATIONS
/// Digital implementation of Format D-01, Section F.
library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/models/sf_observation_model.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/common/widgets/buttons/common_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_checkbox.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_section_header.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_text_field.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/image_preview_widget.dart';

class SectionFSiteObservations extends StatelessWidget {
  const SectionFSiteObservations({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<DailyDatasheetController>();
    return GetBuilder<DailyDatasheetController>(
      id: 'section',
      builder: (_) {
        final o = c.audit.observation;
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          FormSectionHeader(index: 5, complete: c.isComplete(5)),
          const SizedBox(height: AppSizes.borderRadiusXl),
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
          const SizedBox(height: AppSizes.cardRadiusSm),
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
          const SizedBox(height: AppSizes.smMd),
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
          const SizedBox(height: AppSizes.smMd),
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
          CommonCard(
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Attach supporting site observation photographs (e.g., site conditions, dust control measures, or equipment setup).',
                  style: TextStyle(fontSize: AppSizes.fontSizeSm, height: 1.35),
                ),
                const SizedBox(height: AppSizes.smMd),
                Align(
                  alignment: Alignment.centerLeft,
                  child: CommonButton(
                    label: c.isCompressingObservationPhoto &&
                            c.replacingObservationAttachmentId == null
                        ? 'Compressing...'
                        : 'Add image',
                    icon: Iconsax.gallery_add,
                    secondary: true,
                    onPressed: c.isCompressingObservationPhoto
                        ? null
                        : () => c.pickObservationPhoto(context),
                  ),
                ),
                if (o.attachments.isNotEmpty) ...[
                  const SizedBox(height: AppSizes.borderRadiusXl),
                  for (var idx = 0; idx < o.attachments.length; idx++) ...[
                    if (idx > 0) const SizedBox(height: AppSizes.smMd),
                    _ObservationAttachmentItem(
                      attachment: o.attachments[idx],
                      isProcessing: c.isCompressingObservationPhoto,
                      isReplacingThis: c.isCompressingObservationPhoto &&
                          c.replacingObservationAttachmentId ==
                              o.attachments[idx].id,
                      onReplace: () => c.pickObservationPhoto(
                        context,
                        replaceAttachmentId: o.attachments[idx].id,
                      ),
                      onRemove: () =>
                          c.removeAttachment(o.attachments[idx].id),
                    ),
                  ],
                ],
              ],
            ),
          ),
          const SizedBox(height: AppSizes.lg),
        ]);
      },
    );
  }
}

class _ObservationAttachmentItem extends StatelessWidget {
  const _ObservationAttachmentItem({
    required this.attachment,
    required this.isProcessing,
    required this.isReplacingThis,
    required this.onReplace,
    required this.onRemove,
  });

  final AttachmentModel attachment;
  final bool isProcessing;
  final bool isReplacingThis;
  final VoidCallback onReplace;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.cardRadiusSm),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            attachment.label,
            style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppSizes.sm),
          ImagePreviewWidget(
            path: attachment.path,
            height: AppSizes.imgXl,
            fit: BoxFit.contain,
            placeholderText:
                attachment.isPlaceholder ? 'Placeholder' : 'No image',
          ),
          const SizedBox(height: AppSizes.cardRadiusSm),
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: AppSizes.sm,
              runSpacing: AppSizes.sm,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                CommonButton(
                  label: isReplacingThis ? 'Compressing...' : 'Replace image',
                  icon: Iconsax.gallery_edit,
                  secondary: true,
                  onPressed: isProcessing ? null : onReplace,
                ),
                CommonButton(
                  label: 'Remove',
                  icon: Iconsax.trash,
                  secondary: true,
                  onPressed: isProcessing ? null : onRemove,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
