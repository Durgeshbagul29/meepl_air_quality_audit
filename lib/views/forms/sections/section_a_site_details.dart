/// SECTION A – SITE AND MONITORING DETAILS
/// Digital implementation of Format D-01, Section A.
library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/buttons/common_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/models/sf_observation_model.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/validators/validators.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_date_picker.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_dropdown.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_radio_group.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_section_header.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_text_field.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_time_picker.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/image_preview_widget.dart';

class SectionASiteDetails extends StatelessWidget {
  const SectionASiteDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<DailyDatasheetController>();
    return GetBuilder<DailyDatasheetController>(
      id: 'section',
      builder: (_) {
        final s = c.audit.site;
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          FormSectionHeader(index: 0, complete: c.isComplete(0)),
          const SubHeading('Site identity'),
          FieldGrid(children: [
            FormDatePicker(
              label: 'Date of monitoring',
              required: true,
              value: s.monitoringDate,
              onChanged: (d) {
                s.monitoringDate = d;
                c.changed();
              },
            ),
            FormTextField(
              label: 'Report No.',
              required: true,
              prefixText: AppConstants.reportNoPrefix,
              hint: 'e.g. 2026/001',
              initialValue: s.reportNoSuffix,
              onChanged: (v) {
                s.reportNoSuffix = v;
                c.touch();
              },
            ),
            FormTextField(
              label: 'Site ID (BMC inventory)',
              required: true,
              initialValue: s.siteId,
              onChanged: (v) {
                s.siteId = v;
                c.touch();
              },
            ),
            FormDropdown(
              label: 'Ward / Zone',
              required: true,
              items: AppConstants.wards,
              value: s.ward,
              onChanged: (v) {
                s.ward = v;
                c.changed();
              },
            ),
            FormTextField(
              label: 'Developer / Contractor',
              required: true,
              initialValue: s.developer,
              onChanged: (v) {
                s.developer = v;
                c.touch();
              },
            ),
            FormTextField(
              label: 'Project name',
              required: true,
              initialValue: s.projectName,
              onChanged: (v) {
                s.projectName = v;
                c.touch();
              },
            ),
          ]),
          const SizedBox(height: AppSizes.smMd),
          FormTextField(
            label: 'Site address',
            required: true,
            maxLines: 3,
            minLines: 2,
            initialValue: s.address,
            onChanged: (v) {
              s.address = v;
              c.touch();
            },
          ),
          const SizedBox(height: AppSizes.smMd),
          FieldGrid(children: [
            FormTextField(
              label: 'Site contact name',
              required: true,
              initialValue: s.contactName,
              onChanged: (v) {
                s.contactName = v;
                c.touch();
              },
            ),
            FormTextField(
              label: 'Site contact mobile',
              required: true,
              keyboardType: TextInputType.phone,
              inputFormatters: Validators.digits10,
              validator: Validators.mobile,
              initialValue: s.contactMobile,
              onChanged: (v) {
                s.contactMobile = v;
                c.touch();
              },
            ),
          ]),
          const SizedBox(height: AppSizes.borderRadiusXl),
          FormRadioGroup(
            label: 'Project cost category',
            required: true,
            vertical: true,
            options: AppConstants.costCategories.keys.toList(),
            labels: AppConstants.costCategories,
            value: s.costCategory,
            onChanged: (v) {
              s.costCategory = v;
              c.changed();
            },
          ),
          const SubHeading('Monitor details'),
          FieldGrid(children: [
            FormTextField(
              label: 'Monitor vendor',
              required: true,
              initialValue: s.monitorVendor,
              onChanged: (v) {
                s.monitorVendor = v;
                c.touch();
              },
            ),
            FormTextField(
              label: 'Make / Model',
              required: true,
              initialValue: s.makeModel,
              onChanged: (v) {
                s.makeModel = v;
                c.touch();
              },
            ),
            FormTextField(
              label: 'Device ID (BMC Central Server)',
              required: true,
              initialValue: s.deviceId,
              onChanged: (v) {
                s.deviceId = v;
                c.touch();
              },
            ),
          ]),
          const SubHeading('GPS'),
          FieldGrid(children: [
            FormTextField(
              label: 'Registered GPS – latitude',
              required: true,
              keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
              validator: Validators.latitude,
              initialValue: s.regLat,
              onChanged: (v) {
                s.regLat = v;
                c.touch();
              },
            ),
            FormTextField(
              label: 'Registered GPS – longitude',
              required: true,
              keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
              validator: Validators.longitude,
              initialValue: s.regLng,
              onChanged: (v) {
                s.regLng = v;
                c.touch();
              },
            ),
            FormTextField(
              label: 'Observed GPS at audit – latitude',
              required: true,
              keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
              validator: Validators.latitude,
              initialValue: s.obsLat,
              onChanged: (v) {
                s.obsLat = v;
                c.touch();
              },
            ),
            FormTextField(
              label: 'Observed GPS at audit – longitude',
              required: true,
              keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
              validator: Validators.longitude,
              initialValue: s.obsLng,
              onChanged: (v) {
                s.obsLng = v;
                c.touch();
              },
            ),
          ]),
          const SubHeading('Conditions and status'),
          FormRadioGroup(
            label: 'Weather at start',
            required: true,
            options: AppConstants.weather,
            value: s.weather,
            onChanged: (v) {
              s.weather = v;
              c.changed();
            },
          ),
          const SizedBox(height: AppSizes.smMd),
          FormRadioGroup(
            label: 'Construction site status',
            required: true,
            options: AppConstants.workingStatus,
            value: s.siteStatus,
            onChanged: (v) {
              s.siteStatus = v;
              c.changed();
            },
          ),
          const SizedBox(height: AppSizes.smMd),
          FormRadioGroup(
            label: 'Sensor-based Equipment',
            required: true,
            options: AppConstants.workingStatusNA,
            value: s.sensorStatus,
            onChanged: (v) {
              s.sensorStatus = v;
              c.changed();
            },
          ),
          const SizedBox(height: AppSizes.smMd),
          FormRadioGroup(
            label: 'Beta Attenuated Monitor',
            required: true,
            options: AppConstants.workingStatusNA,
            value: s.bamStatus,
            onChanged: (v) {
              s.bamStatus = v;
              c.changed();
            },
          ),
          const SubHeading('Audit type and window'),
          FormRadioGroup(
            label: 'Audit type',
            required: true,
            vertical: true,
            options: AppConstants.auditTypes,
            value: s.auditType,
            onChanged: c.setAuditType,
          ),
          if (s.auditType.isNotEmpty)
            InfoBanner(s.is4h
                ? '4-h audit: Section D shows four hourly rows and Section E is Not Applicable.'
                : s.isRecheck
                    ? 'Recheck: 8-h recheck layout – eight hourly rows in Section D and Section E enabled.'
                    : '8-h audit: Section D shows eight hourly rows and Section E is enabled.'),
          const SizedBox(height: AppSizes.smMd),
          FieldGrid(children: [
            FormTimePicker(
              label: 'Monitoring window – From',
              required: true,
              value: s.windowFrom,
              onChanged: (t) {
                s.windowFrom = t;
                c.changed();
              },
            ),
            FormTimePicker(
              label: 'Monitoring window – To',
              required: true,
              value: s.windowTo,
              onChanged: (t) {
                s.windowTo = t;
                c.changed();
              },
            ),
          ]),
          const SubHeading('Team and inlet'),
          FieldGrid(children: [
            FormTextField(
              label: 'Van number',
              required: true,
              initialValue: s.vanNumber,
              onChanged: (v) {
                s.vanNumber = v;
                c.touch();
              },
            ),
            FormTextField(
              label: 'Name of Team Member 1',
              required: true,
              initialValue: s.teamMember1,
              onChanged: (v) {
                s.teamMember1 = v;
                c.touch();
              },
            ),
            FormTextField(
              label: 'Name of Team Member 2',
              required: true,
              initialValue: s.teamMember2,
              onChanged: (v) {
                s.teamMember2 = v;
                c.touch();
              },
            ),
            FormDropdown(
              label: 'Ref. inlet to sensor/BAM INLET distance (m)',
              required: true,
              items: AppConstants.inletDistances,
              labels: {
                for (final d in AppConstants.inletDistances) d: '$d m',
              },
              value: s.inletDistance,
              onChanged: (v) {
                s.inletDistance = v;
                c.changed();
              },
            ),
          ]),
          const SizedBox(height: AppSizes.borderRadiusXl),
          FormRadioGroup(
            label: 'Height of the inlet of sensor-based equipment from ground',
            required: true,
            options: AppConstants.inletHeights,
            value: s.sensorInletHeight,
            onChanged: (v) {
              s.sensorInletHeight = v;
              c.changed();
            },
          ),
          const SizedBox(height: AppSizes.sm),
          _InletPhotoAttachment(
            title: 'Geo-tagged photo – Sensor-based equipment inlet height',
            photo: s.sensorInletPhoto,
            processing: c.isProcessingSensorInletPhoto,
            onPick: () => c.pickSensorInletPhoto(context),
            onRemove: c.removeSensorInletPhoto,
          ),
          const SizedBox(height: AppSizes.smMd),
          FormRadioGroup(
            label: 'Height of the inlet of BAM equipment from ground',
            required: true,
            options: AppConstants.inletHeights,
            value: s.bamInletHeight,
            onChanged: (v) {
              s.bamInletHeight = v;
              c.changed();
            },
          ),
          const SizedBox(height: AppSizes.sm),
          _InletPhotoAttachment(
            title: 'Geo-tagged photo – BAM equipment inlet height',
            photo: s.bamInletPhoto,
            processing: c.isProcessingBamInletPhoto,
            onPick: () => c.pickBamInletPhoto(context),
            onRemove: c.removeBamInletPhoto,
          ),
          const SizedBox(height: AppSizes.lg),
        ]);
      },
    );
  }
}

class _InletPhotoAttachment extends StatelessWidget {
  const _InletPhotoAttachment({
    required this.title,
    required this.photo,
    required this.processing,
    required this.onPick,
    required this.onRemove,
  });

  final String title;
  final AttachmentModel? photo;
  final bool processing;
  final VoidCallback onPick;
  final Future<void> Function() onRemove;

  @override
  Widget build(BuildContext context) {
    return CommonCard(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: AppSizes.fontSizeSm,
              fontWeight: FontWeight.w600,
              height: 1.35,
            ),
          ),
          const SizedBox(height: AppSizes.xs),
          const Text(
            'Photo will be geo-tagged with current location & date/time and compressed without quality loss.',
            style: TextStyle(fontSize: AppSizes.fontSizeXs, height: 1.3),
          ),
          const SizedBox(height: AppSizes.smMd),
          if (photo == null)
            Align(
              alignment: Alignment.centerLeft,
              child: CommonButton(
                label: processing ? 'Geo-tagging & compressing...' : 'Add image',
                icon: Iconsax.gallery_add,
                secondary: true,
                onPressed: processing ? null : onPick,
              ),
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ImagePreviewWidget(
                  path: photo!.path,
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
                        label: processing
                            ? 'Geo-tagging & compressing...'
                            : 'Replace image',
                        icon: Iconsax.gallery_edit,
                        secondary: true,
                        onPressed: processing ? null : onPick,
                      ),
                      CommonButton(
                        label: 'Remove',
                        icon: Iconsax.trash,
                        secondary: true,
                        onPressed: processing ? null : onRemove,
                      ),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
