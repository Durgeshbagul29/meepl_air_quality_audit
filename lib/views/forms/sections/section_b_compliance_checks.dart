/// SECTION B – COMPLIANCE CHECKS
/// Digital implementation of Format D-01, Section B.
library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/models/sb_compliance_model.dart';
import 'package:meepl_air_quality_audit/models/sf_observation_model.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/common/widgets/buttons/common_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_radio_group.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_section_header.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_text_field.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/image_preview_widget.dart';

class SectionBComplianceChecks extends StatelessWidget {
  const SectionBComplianceChecks({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<DailyDatasheetController>();
    return GetBuilder<DailyDatasheetController>(
      id: 'section',
      builder: (_) {
        final a = c.audit;
        final un = a.unansweredChecks;
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          FormSectionHeader(index: 1, complete: c.isComplete(1)),
          const SizedBox(height: AppSizes.smMd),
          Text(AppConstants.complianceTitle, style: AppTextStyles.h3),
          const SizedBox(height: AppSizes.cardRadiusSm),
          _Counter(label: 'Unanswered', value: '$un', color: un > 0 ? AppColors.warning : AppColors.success),
          const InfoBanner('Counting rule: "No" in B1–B6 is one deficiency each; "Yes" in B7 is one deficiency. Unanswered checks are not counted as deficiencies.'),
          const SizedBox(height: AppSizes.smMd),
          for (final k in a.compliance) _CheckCard(check: k, version: c.formVersion),
          const SubHeading('Compliance Supporting Photographs'),
          _CompliancePhotoCard(
            photos: a.compliancePhotos,
            maxPhotos: DailyDatasheetController.maxCompliancePhotos,
            processing: c.isProcessingCompliancePhoto,
            replacingId: c.replacingCompliancePhotoId,
            onPick: () => c.pickCompliancePhoto(context),
            onReplace: (id) => c.pickCompliancePhoto(context, replaceAttachmentId: id),
            onRemove: c.removeCompliancePhoto,
          ),
          const SizedBox(height: AppSizes.smMd),
        ]);
      },
    );
  }
}

class _Counter extends StatelessWidget {
  const _Counter({required this.label, required this.value, required this.color});
  final String label;
  final String value;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(AppSizes.smMd),
        decoration: BoxDecoration(
          color: AppColors.tint(color, 0.1),
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
          border: Border.all(color: AppColors.tint(color, 0.35)),
        ),
        child: Row(children: [
          Text(value, style: TextStyle(fontSize: AppSizes.fontSizeXXl, fontWeight: FontWeight.w700, color: color)),
          const SizedBox(width: AppSizes.cardRadiusSm),
          Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600))),
        ]),
      );
}

class _CheckCard extends StatelessWidget {
  const _CheckCard({required this.check, required this.version});
  final ComplianceModel check;
  final int version;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<DailyDatasheetController>();
    final answered = check.isAnswered;
    final bad = check.isDeficiency;
    final border = bad ? AppColors.error : (answered ? AppColors.success : AppColors.border);
    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.smMd),
      child: CommonCard(
        color: Colors.white,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.sm, vertical: AppSizes.xs),
              decoration: BoxDecoration(
                color: AppColors.tint(border, 0.12),
                borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
              ),
              child: Text(check.code, style: TextStyle(fontWeight: FontWeight.w700, color: bad ? AppColors.error : AppColors.of(context).primaryDark)),
            ),
            const SizedBox(width: AppSizes.cardRadiusSm),
            Expanded(
              child: Text(
                check.clause.isNotEmpty ? '${check.text} – ${check.clause}' : check.text,
                style: const TextStyle(fontSize: AppSizes.fontSizeSm, height: 1.35),
              ),
            ),
          ]),
          const SizedBox(height: AppSizes.cardRadiusSm),
          FormRadioGroup(
            label: 'Answer',
            options: const ['Yes', 'No'],
            value: check.answerYes == null ? '' : (check.answerYes! ? 'Yes' : 'No'),
            onChanged: (v) {
              check.answerYes = v == 'Yes';
              c.changed();
            },
          ),
          if (!answered)
            const Padding(
              padding: EdgeInsets.only(top: AppSizes.xsSm),
              child: Text('Unanswered', style: TextStyle(fontSize: AppSizes.fontSizeXs, color: AppColors.warning, fontWeight: FontWeight.w600)),
            ),
          if (bad)
            const Padding(
              padding: EdgeInsets.only(top: AppSizes.xsSm),
              child: Text('Counts as a deficiency', style: TextStyle(fontSize: AppSizes.fontSizeXs, color: AppColors.error, fontWeight: FontWeight.w600)),
            ),
          const SizedBox(height: AppSizes.cardRadiusSm),
          FieldGrid(columns: 1, children: [
            FormTextField(
              key: ValueKey('ph_${check.code}_$version'),
              label: 'Photo No.',
              initialValue: check.photoNo,
              onChanged: (v) {
                check.photoNo = v;
                c.touch();
              },
            ),
            FormTextField(
              key: ValueKey('rm_${check.code}_$version'),
              label: 'Remark',
              maxLines: 2,
              initialValue: check.remark,
              onChanged: (v) {
                check.remark = v;
                c.touch();
              },
            ),
          ]),
        ]),
      ),
    );
  }
}

class _CompliancePhotoCard extends StatelessWidget {
  const _CompliancePhotoCard({
    required this.photos,
    required this.maxPhotos,
    required this.processing,
    required this.replacingId,
    required this.onPick,
    required this.onReplace,
    required this.onRemove,
  });

  final List<AttachmentModel> photos;
  final int maxPhotos;
  final bool processing;
  final String? replacingId;
  final VoidCallback onPick;
  final void Function(String id) onReplace;
  final Future<void> Function(String id) onRemove;

  @override
  Widget build(BuildContext context) {
    final canAddMore = photos.length < maxPhotos;
    return CommonCard(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Attach up to 2 supporting photographs for Section B compliance checks (e.g., LED display or monitor location).',
            style: TextStyle(fontSize: AppSizes.fontSizeSm, height: 1.35),
          ),
          const SizedBox(height: AppSizes.xs),
          const Text(
            'Photos will be geo-tagged with current location & date/time and compressed without quality loss.',
            style: TextStyle(fontSize: AppSizes.fontSizeXs, height: 1.3),
          ),
          const SizedBox(height: AppSizes.smMd),
          if (canAddMore)
            Align(
              alignment: Alignment.centerLeft,
              child: CommonButton(
                label: processing && replacingId == null
                    ? 'Geo-tagging & compressing...'
                    : 'Add image (${photos.length}/$maxPhotos)',
                icon: Iconsax.gallery_add,
                secondary: true,
                onPressed: processing ? null : onPick,
              ),
            ),
          if (photos.isNotEmpty) ...[
            if (canAddMore) const SizedBox(height: AppSizes.borderRadiusXl),
            for (var idx = 0; idx < photos.length; idx++) ...[
              if (idx > 0) const SizedBox(height: AppSizes.smMd),
              _CompliancePhotoItem(
                photo: photos[idx],
                isProcessing: processing,
                isReplacingThis: processing && replacingId == photos[idx].id,
                onReplace: () => onReplace(photos[idx].id),
                onRemove: () => onRemove(photos[idx].id),
              ),
            ],
          ],
        ],
      ),
    );
  }
}

class _CompliancePhotoItem extends StatelessWidget {
  const _CompliancePhotoItem({
    required this.photo,
    required this.isProcessing,
    required this.isReplacingThis,
    required this.onReplace,
    required this.onRemove,
  });

  final AttachmentModel photo;
  final bool isProcessing;
  final bool isReplacingThis;
  final VoidCallback onReplace;
  final Future<void> Function() onRemove;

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
            photo.label,
            style: const TextStyle(
              fontSize: AppSizes.fontSizeSm,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSizes.sm),
          ImagePreviewWidget(
            path: photo.path,
            height: AppSizes.imgXl,
            fit: BoxFit.contain,
            placeholderText: 'No image',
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
                  label: isReplacingThis
                      ? 'Geo-tagging & compressing...'
                      : 'Replace image',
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
