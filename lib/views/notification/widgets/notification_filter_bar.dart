import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/controllers/notification_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';

class NotificationFilterBar extends StatelessWidget {
  const NotificationFilterBar({
    super.key,
    required this.selectedFilter,
    required this.unreadCount,
    required this.onSelect,
  });

  final NotificationFilter selectedFilter;
  final int unreadCount;
  final ValueChanged<NotificationFilter> onSelect;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return SizedBox(
      height: AppSizes.imgSm - AppSizes.xxs,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.md,
          vertical: AppSizes.xsSm,
        ),
        scrollDirection: Axis.horizontal,
        itemCount: NotificationFilter.values.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSizes.sm),
        itemBuilder: (context, index) {
          final filter = NotificationFilter.values[index];
          final selected = filter == selectedFilter;
          final label = filter == NotificationFilter.unread && unreadCount > 0
              ? '${filter.label} ($unreadCount)'
              : filter.label;

          return InkWell(
            onTap: () => onSelect(filter),
            borderRadius: BorderRadius.circular(AppSizes.borderRadiusPill),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.borderRadiusXl,
                vertical: AppSizes.xsSm,
              ),
              decoration: BoxDecoration(
                color: selected ? palette.primary : AppColors.card,
                borderRadius: BorderRadius.circular(AppSizes.borderRadiusPill),
                border: Border.all(
                  color: selected ? palette.primary : AppColors.border,
                ),
              ),
              child: Center(
                child: Text(
                  label,
                  style: AppTextStyles.captionBold.copyWith(
                    color: selected ? Colors.white : AppColors.textSecondary,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
