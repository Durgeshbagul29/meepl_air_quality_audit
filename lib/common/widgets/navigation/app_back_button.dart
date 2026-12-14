import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

/// Reusable iOS-style rounded back button for app bars and custom headers.
///
/// Defaults to [Navigator.maybePop] so [PopScope] and [AppBackScope] handlers
/// (including dashboard return and double-press-to-exit) continue working.
class AppBackButton extends StatelessWidget {
  const AppBackButton({
    super.key,
    this.onPressed,
    this.iconColor,
    this.backgroundColor,
    this.size = AppSizes.iconBack,
    this.tooltip,
  });

  final VoidCallback? onPressed;
  final Color? iconColor;
  final Color? backgroundColor;
  final double size;
  final String? tooltip;

  /// Returns an [AppBackButton] when the current route can be dismissed, or
  /// `null` otherwise so [AppBar] does not reserve leading space.
  static Widget? maybeFor(
    BuildContext context, {
    VoidCallback? onPressed,
    Color? iconColor,
    Color? backgroundColor,
    double size = AppSizes.iconBack,
  }) {
    final canDismiss = ModalRoute.of(context)?.impliesAppBarDismissal ?? false;
    if (!canDismiss) return null;
    return AppBackButton(
      onPressed: onPressed,
      iconColor: iconColor,
      backgroundColor: backgroundColor,
      size: size,
    );
  }

  @override
  Widget build(BuildContext context) {
    final effectiveTooltip =
        tooltip ?? MaterialLocalizations.of(context).backButtonTooltip;
    final resolvedColor =
        iconColor ?? IconTheme.of(context).color ?? Theme.of(context).appBarTheme.foregroundColor;

    final effectiveIcon = Icon(
      Icons.arrow_back_ios_new_rounded,
      size: size,
      color: resolvedColor,
    );

    return Padding(
      padding: const EdgeInsets.only(left: AppSizes.xs),
      child: Center(
        child: IconButton(
          tooltip: effectiveTooltip,
          onPressed: onPressed ?? () => Navigator.maybePop(context),
          padding: EdgeInsets.zero,
          alignment: Alignment.center,
          constraints: const BoxConstraints(
            minWidth: AppSizes.minTouchTarget,
            minHeight: AppSizes.minTouchTarget,
          ),
          icon: backgroundColor == null
              ? effectiveIcon
              : Container(
                  width: AppSizes.iconButtonBox,
                  height: AppSizes.iconButtonBox,
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: effectiveIcon,
                ),
        ),
      ),
    );
  }
}
