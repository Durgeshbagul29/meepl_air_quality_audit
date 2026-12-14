import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

class CommonButton extends StatelessWidget {
  const CommonButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.secondary = false,
    this.loading = false,
    this.expand = false,
  });
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool secondary;
  final bool loading;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final child = loading
        ? const SizedBox(
            width: AppSizes.iconMdSm,
            height: AppSizes.iconMdSm,
            child: CircularProgressIndicator(strokeWidth: AppSizes.borderWidthBold),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: AppSizes.iconSmMd),
                const SizedBox(width: AppSizes.sm),
              ],
              Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
            ],
          );
    final cb = loading ? null : onPressed;
    final btn = secondary
        ? OutlinedButton(onPressed: cb, child: child)
        : ElevatedButton(onPressed: cb, child: child);
    return expand ? SizedBox(width: double.infinity, child: btn) : btn;
  }
}
