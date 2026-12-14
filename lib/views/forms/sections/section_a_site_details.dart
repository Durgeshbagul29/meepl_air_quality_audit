/// SECTION A – SITE AND MONITORING DETAILS
/// Digital implementation of Format D-01, Section A.
library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/validators/validators.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_date_picker.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_dropdown.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_radio_group.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_section_header.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_text_field.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_time_picker.dart';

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
            FormDatePicker(
              label: 'Date of installation',
              required: true,
              value: s.installationDate,
              onChanged: (d) {
                s.installationDate = d;
                c.changed();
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
              label: 'Audit Engineer',
              required: true,
              initialValue: s.auditEngineer,
              onChanged: (v) {
                s.auditEngineer = v;
                c.touch();
              },
            ),
            FormTextField(
              label: 'Field Assistant',
              required: true,
              initialValue: s.fieldAssistant,
              onChanged: (v) {
                s.fieldAssistant = v;
                c.touch();
              },
            ),
            FormTextField(
              label: 'Driver',
              required: true,
              initialValue: s.driver,
              onChanged: (v) {
                s.driver = v;
                c.touch();
              },
            ),
            FormTextField.numeric(
              label: 'Reference inlet to sensor/BAM inlet distance',
              required: true,
              suffixText: 'm',
              initialValue: s.inletDistance,
              onChanged: (v) {
                s.inletDistance = v;
                c.touch();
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
          const SizedBox(height: AppSizes.lg),
        ]);
      },
    );
  }
}
