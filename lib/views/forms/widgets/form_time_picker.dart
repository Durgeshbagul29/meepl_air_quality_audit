import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/formatters/date_time_utils.dart';

/// Stores times as 'HH:mm' strings.
class FormTimePicker extends StatelessWidget {
  const FormTimePicker({super.key, required this.label, required this.value, required this.onChanged, this.required = false});
  final String label;
  final String value;
  final ValueChanged<String> onChanged;
  final bool required;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppSizes.inputFieldRadius),
      onTap: () async {
        final picked = await showTimePicker(
          context: context,
          initialTime: DateTimeUtils.parseTime(value) ?? TimeOfDay.now(),
        );
        if (picked != null) onChanged(DateTimeUtils.formatTimeOfDay(picked));
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: required ? '$label *' : label,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          suffixIcon: const Icon(Iconsax.clock, size: AppSizes.iconSmMd),
        ),
        child: Text(value.isEmpty ? 'Select time' : DateTimeUtils.displayTime(value),
            style: TextStyle(color: value.isEmpty ? Colors.grey : null)),
      ),
    );
  }
}
