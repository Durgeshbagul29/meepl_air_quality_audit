import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/controllers/dashboard_controller.dart';
import 'package:meepl_air_quality_audit/controllers/navigation_controller.dart';
import 'package:meepl_air_quality_audit/utils/helpers/app_helpers.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Get.find<DashboardController>().user;
    return Container(
      padding: EdgeInsets.fromLTRB(16, MediaQuery.of(context).padding.top + 14, 16, 22),
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [AppColors.primary, AppColors.darkGreen], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(26)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            width: 40,
            height: 40,
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
            child: SvgPicture.asset('assets/images/meepl_logo.svg'),
          ),
          const SizedBox(width: 10),
          const Text('MEEPL', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, letterSpacing: 2)),
          const Spacer(),
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => AppHelpers.info('No new notifications (demo).'),
            icon: const Icon(Icons.notifications_none, color: Colors.white),
          ),
          InkWell(
            onTap: () => Get.find<NavigationController>().select(3),
            borderRadius: BorderRadius.circular(20),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.lightGreen,
              child: Text(user.initials, style: const TextStyle(color: AppColors.darkGreen, fontWeight: FontWeight.w700)),
            ),
          ),
        ]),
        const SizedBox(height: 18),
        const Text('Welcome back,', style: TextStyle(color: Colors.white70)),
        Text(user.name, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
        const SizedBox(height: 2),
        const Text('Air Quality Audit • Sample data', style: TextStyle(color: Colors.white70, fontSize: 12)),
      ]),
    );
  }
}
