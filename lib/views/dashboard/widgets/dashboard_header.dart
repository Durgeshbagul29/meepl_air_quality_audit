import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/images.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/controllers/dashboard_controller.dart';
import 'package:meepl_air_quality_audit/controllers/navigation_controller.dart';
import 'package:meepl_air_quality_audit/controllers/notification_controller.dart';
import 'package:meepl_air_quality_audit/routes/route_names.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Get.find<DashboardController>().user;
    final palette = AppColors.of(context);
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: palette.linearGradient,
        borderRadius: const BorderRadius.vertical(
          bottom: Radius.circular(AppSizes.borderRadiusNav),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -AppSizes.xl,
            bottom: -AppSizes.xxl,
            child: IgnorePointer(
              child: Container(
                width: AppSizes.imgLg,
                height: AppSizes.imgLg,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.10),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.3),
                    width: AppSizes.borderWidthBold,
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSizes.md,
                AppSizes.borderRadiusXl,
                AppSizes.md,
                AppSizes.mdLg,
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Container(
                width: AppSizes.xxl,
                height: AppSizes.xxl,
                padding: const EdgeInsets.all(AppSizes.xs),
                decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                child: SvgPicture.asset(AppImages.meeplLogo),
              ),
              const SizedBox(width: AppSizes.cardRadiusSm),
              const Text('MEEPL', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, letterSpacing: 2)),
              const Spacer(),
              Obx(() {
                final unread = Get.isRegistered<NotificationController>()
                    ? Get.find<NotificationController>().unreadCount
                    : 0;
                return IconButton(
                  tooltip: 'Notifications',
                  onPressed: () => Get.toNamed(RouteNames.notifications),
                  icon: Badge(
                    isLabelVisible: unread > 0,
                    label: Text('$unread'),
                    child: const Icon(Iconsax.notification, color: Colors.white),
                  ),
                );
              }),
              InkWell(
                onTap: () => Get.find<NavigationController>()
                    .select(NavigationController.profileIndex),
                borderRadius: BorderRadius.circular(AppSizes.borderRadiusPill),
                child: CircleAvatar(
                  radius: AppSizes.iconSmMd,
                  backgroundColor: palette.primaryLight,
                  child: Text(user.initials, style: TextStyle(color: palette.primaryDark, fontWeight: FontWeight.w700)),
                ),
              ),
            ]),
            const SizedBox(height: AppSizes.mdLg),
            const Text('Welcome back,', style: TextStyle(color: Colors.white70)),
            Text(
              user.name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: AppSizes.fontSizeXXl,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppSizes.xxs),
            const Text(
              'Air Quality Audit • Sample data',
              style: TextStyle(
                color: Colors.white70,
                fontSize: AppSizes.fontSizeXs,
              ),
            ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
