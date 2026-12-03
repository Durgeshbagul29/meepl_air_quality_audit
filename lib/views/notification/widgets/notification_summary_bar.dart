import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';

class NotificationSummaryBar extends StatelessWidget {
  const NotificationSummaryBar({
    super.key,
    required this.totalCount,
    required this.unreadCount,
    required this.onMarkAllRead,
  });

  final int totalCount;
  final int unreadCount;
  final VoidCallback onMarkAllRead;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 6),
      child: Row(
        children: [
          Text(
            unreadCount > 0
                ? '$unreadCount unread of $totalCount'
                : '$totalCount notification${totalCount == 1 ? '' : 's'}',
            style: AppTextStyles.captionBold,
          ),
          const Spacer(),
          if (unreadCount > 0)
            TextButton.icon(
              onPressed: onMarkAllRead,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              icon: Icon(
                Iconsax.tick_circle,
                size: 16,
                color: palette.primary,
              ),
              label: Text(
                'Mark all read',
                style: AppTextStyles.captionBold.copyWith(
                  color: palette.primary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
