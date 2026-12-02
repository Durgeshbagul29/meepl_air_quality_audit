import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/routes/route_names.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/controllers/dashboard_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/common/widgets/appbar/common_app_bar.dart';
import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final u = Get.find<DashboardController>().user;
    final palette = AppColors.of(context);
    return Scaffold(
      appBar: const CommonAppBar(title: 'Profile'),
      body: SafeArea(
        top: false,
        bottom: false,
        child: ListView(padding: const EdgeInsets.all(16), children: [
        CommonCard(
          child: Column(children: [
            CircleAvatar(
              radius: 36,
              backgroundColor: palette.primaryLight,
              child: Text(u.initials, style: TextStyle(fontSize: 26, color: palette.primaryDark, fontWeight: FontWeight.w700)),
            ),
            const SizedBox(height: 12),
            Text(u.name, style: AppTextStyles.h2),
            Text(u.role, style: AppTextStyles.caption),
            const Divider(height: 28),
            _row(Iconsax.personalcard, 'Employee ID', u.employeeId),
            _row(Iconsax.sms, 'Email', u.email),
            _row(Iconsax.building, 'Organisation', 'MEEPL (demo profile)'),
          ]),
        ),
        const SizedBox(height: 12),
        CommonCard(
          onTap: () => Get.toNamed(RouteNames.settings),
          child: Row(children: [
            Icon(Iconsax.setting_2, color: palette.primary),
            const SizedBox(width: 12),
            Expanded(child: Text('Settings & About', style: AppTextStyles.bodyBold)),
            const Icon(Iconsax.arrow_right_3),
          ]),
        ),
        const SizedBox(height: 12),
        Text(AppConstants.mockNotice, style: AppTextStyles.caption),
      ]),
      ),
    );
  }

  Widget _row(IconData i, String l, String v) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(children: [
          Icon(i, size: 18, color: AppColors.textSecondary),
          const SizedBox(width: 10),
          Text(l, style: AppTextStyles.caption),
          const Spacer(),
          Flexible(child: Text(v, style: AppTextStyles.body, overflow: TextOverflow.ellipsis)),
        ]),
      );
}
