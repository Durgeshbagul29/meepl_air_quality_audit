/// SECTION C – COMPLIANCE CHECKS
/// Digital implementation of Format D-01, Section C.
library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/helpers/image_picker_helper.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/models/sc_compliance_model.dart';
import 'package:meepl_air_quality_audit/models/sh_observation_model.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/common/widgets/buttons/common_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_radio_group.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_section_header.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_text_field.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/image_preview_widget.dart';

class SectionCComplianceChecks extends StatelessWidget {
  const SectionCComplianceChecks({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<DailyDatasheetController>();
    return GetBuilder<DailyDatasheetController>(
      id: 'section',
      builder: (_) {
        final a = c.audit;
        final un = a.unansweredChecks;
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          FormSectionHeader(index: 2, complete: c.isComplete(2)),
          const SizedBox(height: 12),
          Text(AppConstants.complianceTitle, style: AppTextStyles.h3),
          const SizedBox(height: 10),
          _Counter(label: 'Unanswered', value: '$un', color: un > 0 ? AppColors.warning : AppColors.success),
          const InfoBanner('Counting rule: "No" in C1–C7 is one deficiency each; "Yes" in C8 is one deficiency. Unanswered checks are not counted as deficiencies.'),
          const SizedBox(height: 12),
          for (final k in a.compliance) _CheckCard(check: k, version: c.formVersion),
          const SubHeading('Compliance Supporting Photograph'),
          _CompliancePhotoCard(
            photo: a.compliancePhoto,
            onPicked: c.setCompliancePhoto,
            onRemove: c.removeCompliancePhoto,
          ),
          const SizedBox(height: 12),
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
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.tint(color, 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.tint(color, 0.35)),
        ),
        child: Row(children: [
          Text(value, style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: color)),
          const SizedBox(width: 10),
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
      margin: const EdgeInsets.only(bottom: 12),
      child: CommonCard(
        color: Colors.white,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.tint(border, 0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(check.code, style: TextStyle(fontWeight: FontWeight.w700, color: bad ? AppColors.error : AppColors.of(context).primaryDark)),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text('${check.text} – ${check.clause}', style: const TextStyle(fontSize: 14, height: 1.35)),
            ),
          ]),
          const SizedBox(height: 10),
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
              padding: EdgeInsets.only(top: 6),
              child: Text('Unanswered', style: TextStyle(fontSize: 12, color: AppColors.warning, fontWeight: FontWeight.w600)),
            ),
          if (bad)
            const Padding(
              padding: EdgeInsets.only(top: 6),
              child: Text('Counts as a deficiency', style: TextStyle(fontSize: 12, color: AppColors.error, fontWeight: FontWeight.w600)),
            ),
          const SizedBox(height: 10),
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

class _CompliancePhotoCard extends StatefulWidget {
  const _CompliancePhotoCard({
    required this.photo,
    required this.onPicked,
    required this.onRemove,
  });

  final AttachmentModel? photo;
  final Future<void> Function(String path) onPicked;
  final Future<void> Function() onRemove;

  @override
  State<_CompliancePhotoCard> createState() => _CompliancePhotoCardState();
}

class _CompliancePhotoCardState extends State<_CompliancePhotoCard> {
  bool _processing = false;

  Future<void> _pickImage() async {
    if (_processing) return;
    setState(() => _processing = true);
    try {
      final path = await ImagePickerHelper.pickAndCompressImage(
        context,
        prefix: 'sec_c',
      );
      if (path != null && mounted) {
        await widget.onPicked(path);
      }
    } finally {
      if (mounted) setState(() => _processing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final photo = widget.photo;
    return CommonCard(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Attach a supporting photograph for Section C compliance checks (e.g., LED display, SIM/internet setup, or monitor location)?',
            style: TextStyle(fontSize: 14, height: 1.35),
          ),
          const SizedBox(height: 12),
          if (photo == null)
            Align(
              alignment: Alignment.centerLeft,
              child: CommonButton(
                label: _processing ? 'Compressing...' : 'Add image',
                icon: Iconsax.gallery_add,
                secondary: true,
                onPressed: _processing ? null : _pickImage,
              ),
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ImagePreviewWidget(
                  path: photo.path,
                  height: 160,
                  placeholderText: 'No image',
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    CommonButton(
                      label: _processing ? 'Compressing...' : 'Replace image',
                      icon: Iconsax.gallery_edit,
                      secondary: true,
                      onPressed: _processing ? null : _pickImage,
                    ),
                    CommonButton(
                      label: 'Remove',
                      icon: Iconsax.trash,
                      secondary: true,
                      onPressed: _processing ? null : widget.onRemove,
                    ),
                  ],
                ),
              ],
            ),
        ],
      ),
    );
  }
}
