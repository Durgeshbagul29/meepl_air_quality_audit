import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/common/widgets/appbar/common_app_bar.dart';
import 'package:meepl_air_quality_audit/controllers/profile/profile_controller.dart';
import 'package:meepl_air_quality_audit/routes/route_names.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/views/profile/widgets/profile_info_card.dart';
import 'package:meepl_air_quality_audit/views/profile/widgets/profile_logout_tile.dart';
import 'package:meepl_air_quality_audit/views/profile/widgets/profile_settings_tile.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<ProfileController>()
        ? Get.find<ProfileController>()
        : Get.put(ProfileController());
    return Scaffold(
      appBar: const CommonAppBar(title: 'Profile'),
      body: SafeArea(
        top: false,
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.all(AppSizes.md),
          children: [
            ProfileInfoCard(user: controller.user),
            const SizedBox(height: AppSizes.mdLg),
            Padding(
              padding: const EdgeInsets.only(
                left: AppSizes.xs,
                bottom: AppSizes.sm,
              ),
              child: Text(
                'Account & Preferences',
                style: AppTextStyles.caption.copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.4,
                ),
              ),
            ),
            ProfileSettingsTile(
              onTap: () => Get.toNamed(RouteNames.settings),
            ),
            const SizedBox(height: AppSizes.smMd),
            ProfileLogoutTile(
              onTap: controller.confirmAndLogout,
            ),
            const SizedBox(height: AppSizes.mdLg),
            Center(
              child: Text(
                AppConstants.production,
                textAlign: TextAlign.center,
                style: AppTextStyles.caption.copyWith(color: AppColors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
