import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';

class FormCheckbox extends StatelessWidget {
  const FormCheckbox({super.key, required this.label, required this.value, required this.onChanged, this.enabled = true});
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: enabled ? () => onChanged(!value) : null,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 44),
        child: Row(children: [
          Checkbox(
            value: value,
            activeColor: AppColors.of(context).primary,
            onChanged: enabled ? (v) => onChanged(v ?? false) : null,
          ),
          Expanded(child: Text(label, style: const TextStyle(fontSize: 14))),
        ]),
      ),
    );
  }
}
