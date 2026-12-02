import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

/// Shared icon, title, and optional message layout for [AppLoaders] toasts.
class ToastContentWidget extends StatelessWidget {
  const ToastContentWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    required this.titleStyle,
    required this.messageStyle,
  });

  final Widget icon;
  final String title;
  final String message;
  final TextStyle titleStyle;
  final TextStyle messageStyle;

  @override
  Widget build(BuildContext context) {
    final hasIcon = icon is! SizedBox;

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment:
          hasIcon ? MainAxisAlignment.start : MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (hasIcon) ...[
          IconTheme.merge(
            data: const IconThemeData(
              size: AppSizes.iconMd,
              color: AppColors.white,
            ),
            child: icon,
          ),
          const SizedBox(width: AppSizes.buttonRadius),
        ],
        Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment:
                hasIcon ? CrossAxisAlignment.start : CrossAxisAlignment.center,
            children: [
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: hasIcon ? TextAlign.start : TextAlign.center,
                style: titleStyle,
              ),
              if (message.isNotEmpty) ...[
                const SizedBox(height: AppSizes.cardElevation),
                Text(
                  message,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  textAlign: hasIcon ? TextAlign.start : TextAlign.center,
                  style: messageStyle,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
