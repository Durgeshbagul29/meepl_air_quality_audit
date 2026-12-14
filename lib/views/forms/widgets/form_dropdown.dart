import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

/// Dropdown built on InputDecorator so it works identically on all Flutter versions.
class FormDropdown extends StatelessWidget {
  const FormDropdown({
    super.key,
    required this.label,
    required this.items,
    required this.value,
    required this.onChanged,
    this.required = false,
    this.labels,
  });
  final String label;
  final List<String> items;
  final String value;
  final ValueChanged<String> onChanged;
  final bool required;
  final Map<String, String>? labels;

  @override
  Widget build(BuildContext context) {
    final current = items.contains(value) ? value : null;
    return InputDecorator(
      isEmpty: current == null,
      decoration: InputDecoration(
        labelText: required ? '$label *' : label,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSizes.borderRadiusXl,
          vertical: AppSizes.xsSm,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: current,
          isExpanded: true,
          hint: const Text('Select'),
          items: [
            for (final i in items)
              DropdownMenuItem(value: i, child: Text(labels?[i] ?? i, overflow: TextOverflow.ellipsis)),
          ],
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        ),
      ),
    );
  }
}
