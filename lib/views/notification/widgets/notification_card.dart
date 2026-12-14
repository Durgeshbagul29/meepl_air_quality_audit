import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/models/notification_model.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.notification,
    required this.onTap,
    required this.onDismissed,
  });

  final AppNotification notification;
  final VoidCallback onTap;
  final VoidCallback onDismissed;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final categoryColor = notification.category.color;
    final isUnread = !notification.isRead;

    return Dismissible(
      key: ValueKey(notification.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDismissed(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.mdLg),
        decoration: BoxDecoration(
          color: AppColors.tint(AppColors.error, 0.12),
          borderRadius: BorderRadius.circular(AppSizes.cardRadiusLg),
        ),
        child: const Icon(Icons.delete_outline, color: AppColors.error),
      ),
      child: CommonCard(
        onTap: onTap,
        color: isUnread
            ? AppColors.tint(palette.primaryLight, 0.45)
            : AppColors.card,
        padding: const EdgeInsets.all(AppSizes.borderRadiusXl),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: AppSizes.xxl,
              height: AppSizes.xxl,
              decoration: BoxDecoration(
                color: AppColors.tint(categoryColor, 0.12),
                borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
              ),
              child: Icon(
                notification.category.icon,
                color: categoryColor,
                size: AppSizes.iconMdSm,
              ),
            ),
            const SizedBox(width: AppSizes.smMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          notification.title,
                          style: isUnread
                              ? AppTextStyles.bodyBold
                              : AppTextStyles.h3,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (isUnread) ...[
                        const SizedBox(width: AppSizes.sm),
                        Container(
                          width: AppSizes.sm,
                          height: AppSizes.sm,
                          decoration: BoxDecoration(
                            color: palette.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: AppSizes.xs),
                  Text(
                    notification.message,
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.textPrimary,
                      height: 1.35,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSizes.sm),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSizes.sm,
                          vertical: AppSizes.xxs,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.tint(categoryColor, 0.10),
                          borderRadius: BorderRadius.circular(AppSizes.borderRadiusPill),
                        ),
                        child: Text(
                          notification.category.label,
                          style: AppTextStyles.captionBold.copyWith(
                            color: categoryColor,
                            fontSize: AppSizes.fontSizeXxs,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        _formatTimestamp(notification.timestamp),
                        style: AppTextStyles.caption.copyWith(
                          fontSize: AppSizes.fontSizeCaptionSm,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _formatTimestamp(DateTime timestamp) {
    final diff = DateTime.now().difference(timestamp);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays == 1) return 'Yesterday';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return DateFormat('dd MMM yyyy').format(timestamp);
  }
}
