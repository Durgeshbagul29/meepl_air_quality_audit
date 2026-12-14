import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/common/widgets/navigation/app_back_button.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CommonAppBar({
    super.key,
    required this.title,
    this.actions,
    this.subtitle,
    this.leading,
    this.showBackButton,
    this.onBackPressed,
  });

  final String title;
  final String? subtitle;
  final List<Widget>? actions;
  final Widget? leading;
  final bool? showBackButton;
  final VoidCallback? onBackPressed;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final resolvedLeading = leading ??
        (showBackButton == true
            ? AppBackButton(onPressed: onBackPressed)
            : showBackButton == false
                ? null
                : AppBackButton.maybeFor(context, onPressed: onBackPressed));

    return AppBar(
      automaticallyImplyLeading: showBackButton ?? true,
      leading: resolvedLeading,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title, overflow: TextOverflow.ellipsis),
          if (subtitle != null)
            Text(
              subtitle!,
              style: const TextStyle(
                fontSize: AppSizes.fontSizeCaptionSm,
                color: Colors.white70,
              ),
              overflow: TextOverflow.ellipsis,
            ),
        ],
      ),
      actions: actions,
    );
  }
}
