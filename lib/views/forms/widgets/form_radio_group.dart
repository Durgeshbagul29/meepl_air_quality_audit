import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';

/// Radio selection built from tappable tiles (no deprecated Radio API).
class FormRadioGroup extends StatelessWidget {
  const FormRadioGroup({
    super.key,
    required this.label,
    required this.options,
    required this.value,
    required this.onChanged,
    this.required = false,
    this.labels,
    this.vertical = false,
  });
  final String label;
  final List<String> options;
  final String value;
  final ValueChanged<String> onChanged;
  final bool required;
  final Map<String, String>? labels;
  final bool vertical;

  @override
  Widget build(BuildContext context) {
    final tiles = [
      for (final o in options)
        _RadioTile(
          text: labels?[o] ?? o,
          selected: o == value,
          onTap: () => onChanged(o),
          expand: vertical,
        ),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(required ? '$label *' : label, style: AppTextStyles.captionBold),
      const SizedBox(height: AppSizes.xsSm),
      if (vertical)
        Column(children: tiles)
      else
        Wrap(spacing: AppSizes.sm, runSpacing: AppSizes.sm, children: tiles),
    ]);
  }
}

class _RadioTile extends StatelessWidget {
  const _RadioTile({required this.text, required this.selected, required this.onTap, required this.expand});
  final String text;
  final bool selected;
  final VoidCallback onTap;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final radius = BorderRadius.circular(AppSizes.borderRadiusLg);
    final tile = InkWell(
      borderRadius: radius,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      focusColor: Colors.transparent,
      splashFactory: NoSplash.splashFactory,
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: AppSizes.imgSm - AppSizes.xs),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.smMd,
          vertical: AppSizes.sm,
        ),
        decoration: BoxDecoration(
          color: selected ? palette.primaryLight : Colors.white,
          borderRadius: radius,
          border: Border.all(
            color: selected ? palette.primary : AppColors.border,
            width: selected ? AppSizes.borderWidthThick : AppSizes.borderWidth,
          ),
        ),
        child: Row(mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min, children: [
          Icon(selected ? Iconsax.record_circle5 : Iconsax.record,
              size: AppSizes.iconMdSm, color: selected ? palette.primary : AppColors.textSecondary),
          const SizedBox(width: AppSizes.sm),
          Flexible(child: Text(text, style: const TextStyle(fontSize: AppSizes.fontSizeSm))),
        ]),
      ),
    );
    if (!expand) return tile;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.sm),
      child: tile,
    );
  }
}
