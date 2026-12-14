import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:signature/signature.dart' as sig;

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/controllers/signature_controller.dart';
import 'package:meepl_air_quality_audit/models/sj_signoff_model.dart';
import 'package:meepl_air_quality_audit/common/widgets/buttons/common_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/common/widgets/dialogs/confirmation_dialog.dart';
import 'package:meepl_air_quality_audit/common/widgets/states/status_badge.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_date_picker.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_text_field.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_time_picker.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/image_preview_widget.dart';

/// One independent sign-off block (name, signature PNG, date, time, status).
class SignatureCaptureWidget extends StatelessWidget {
  const SignatureCaptureWidget({super.key, required this.index, required this.signoff});
  final int index;
  final SignoffModel signoff;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<DailyDatasheetController>();
    final signed = signoff.isSigned;
    final palette = AppColors.of(context);
    return CommonCard(
      margin: const EdgeInsets.only(bottom: AppSizes.borderRadiusXl),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          CircleAvatar(
            radius: AppSizes.borderRadiusXl,
            backgroundColor: palette.primaryLight,
            child: Text('${index + 1}', style: TextStyle(color: palette.primary, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(width: AppSizes.cardRadiusSm),
          Expanded(child: Text(signoff.role, style: AppTextStyles.h3)),
          StatusBadge(signed ? 'Signed' : 'Pending'),
        ]),
        const SizedBox(height: AppSizes.smMd),
        FormTextField(
          label: 'Name',
          initialValue: signoff.name,
          onChanged: (v) {
            signoff.name = v;
            c.touch();
          },
        ),
        const SizedBox(height: AppSizes.smMd),
        ImagePreviewWidget(
          path: signoff.signatureImagePath,
          height: AppSizes.imgLg - AppSizes.mdLg,
          placeholderText: signed ? 'Sample record – no signature file' : 'Signature pending',
        ),
        const SizedBox(height: AppSizes.cardRadiusSm),
        Wrap(spacing: AppSizes.sm, runSpacing: AppSizes.sm, children: [
          CommonButton(
            label: signed ? 'Replace Signature' : 'Capture Signature',
            icon: Iconsax.pen_tool_2,
            onPressed: () async {
              final path = await Get.dialog<String>(
                SignatureDialog(roleKey: 'role${index + 1}', roleTitle: signoff.role),
                barrierDismissible: false,
              );
              if (path != null) await c.setSignature(index, path);
            },
          ),
          if (signed)
            CommonButton(
              label: 'Clear',
              icon: Iconsax.trash,
              secondary: true,
              onPressed: () async {
                final ok = await ConfirmationDialog.show(
                  title: 'Clear signature?',
                  message: 'The saved signature image for this role will be removed.',
                  confirmLabel: 'Clear',
                  destructive: true,
                );
                if (ok) await c.clearSignature(index);
              },
            ),
        ]),
        const SizedBox(height: AppSizes.smMd),
        FieldGrid2(children: [
          FormDatePicker(
            label: 'Date',
            value: signoff.signedDate,
            onChanged: (d) {
              signoff.signedDate = d;
              c.changed();
            },
          ),
          FormTimePicker(
            label: 'Time',
            value: signoff.signedTime,
            onChanged: (t) {
              signoff.signedTime = t;
              c.changed();
            },
          ),
        ]),
      ]),
    );
  }
}

/// Always two equal columns (date + time fit side by side even on phones).
class FieldGrid2 extends StatelessWidget {
  const FieldGrid2({super.key, required this.children});
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const SizedBox(width: AppSizes.cardRadiusSm),
            Expanded(child: children[i]),
          ],
        ],
      );
}

/// Drawing dialog. Pops with the saved PNG file path, or null when cancelled.
class SignatureDialog extends StatefulWidget {
  const SignatureDialog({super.key, required this.roleKey, required this.roleTitle});
  final String roleKey;
  final String roleTitle;

  @override
  State<SignatureDialog> createState() => _SignatureDialogState();
}

class _SignatureDialogState extends State<SignatureDialog> {
  late final String _tag = 'sig_${widget.roleKey}_${DateTime.now().microsecondsSinceEpoch}';
  late final SignatureCaptureController _ctrl = Get.put(SignatureCaptureController(), tag: _tag);

  @override
  void dispose() {
    Get.delete<SignatureCaptureController>(tag: _tag);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.all(AppSizes.md),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.cardRadiusLg)),
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Sign here', style: AppTextStyles.h2),
          Text(widget.roleTitle, style: AppTextStyles.caption),
          const SizedBox(height: AppSizes.smMd),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.border, width: AppSizes.borderWidthThick),
              borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
            ),
            clipBehavior: Clip.antiAlias,
            child: sig.Signature(controller: _ctrl.pad, height: AppSizes.imgXXl, backgroundColor: Colors.white),
          ),
          Obx(() => _ctrl.error.value == null
              ? const SizedBox(height: AppSizes.sm)
              : Padding(
                  padding: const EdgeInsets.only(top: AppSizes.sm),
                  child: Text(_ctrl.error.value!, style: const TextStyle(color: AppColors.error, fontSize: AppSizes.fontSizeXs)),
                )),
          const SizedBox(height: AppSizes.xs),
          Row(children: [
            TextButton.icon(onPressed: _ctrl.clearPad, icon: const Icon(Iconsax.refresh), label: const Text('Clear')),
            const Spacer(),
            TextButton(onPressed: () => Get.back<String>(), child: const Text('Cancel')),
            const SizedBox(width: AppSizes.xsSm),
            Obx(() => ElevatedButton(
                  style: ElevatedButton.styleFrom(minimumSize: const Size(AppSizes.imgLg - AppSizes.cardRadiusSm, AppSizes.imgSm - AppSizes.xs)),
                  onPressed: _ctrl.isSaving.value
                      ? null
                      : () async {
                          final path = await _ctrl.saveSignature(widget.roleKey);
                          if (path != null) Get.back<String>(result: path);
                        },
                  child: _ctrl.isSaving.value
                      ? const SizedBox(width: AppSizes.iconSmMd, height: AppSizes.iconSmMd, child: CircularProgressIndicator(strokeWidth: AppSizes.borderWidthBold))
                      : const Text('Save Signature'),
                )),
          ]),
        ]),
      ),
    );
  }
}
