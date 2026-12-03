import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/navigation/app_back_scope.dart';
import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/controllers/navigation_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/views/audits/audit_list_screen.dart';
import 'package:meepl_air_quality_audit/views/dashboard/dashboard_screen.dart';
import 'package:meepl_air_quality_audit/views/profile/profile_screen.dart';

/// Hosts bottom-navigation tabs: Dashboard, Audits, Profile.
class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  static const List<Widget> _screens = <Widget>[
    DashboardScreen(),
    AuditListScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = NavigationController.instance;
    final palette = AppColors.of(context);

    return AppBackScope.mainMenuShell(
      child: Scaffold(
        backgroundColor: palette.background,
        body: Obx(() {
          final safeIndex =
              controller.index.value.clamp(0, _screens.length - 1);
          return IndexedStack(
            index: safeIndex,
            children: _screens,
          );
        }),
        floatingActionButton: Obx(
          () => controller.index.value == NavigationController.profileIndex
              ? const SizedBox.shrink()
              : FloatingActionButton.extended(
                  backgroundColor: palette.primary,
                  foregroundColor: Colors.white,
                  onPressed: () => Get.find<AuditController>()
                      .createNewAudit(fromMainMenu: true),
                  icon: const Icon(Iconsax.add),
                  label: const Text('New Audit'),
                ),
        ),
        bottomNavigationBar: Obx(
          () => NavigationBar(
            selectedIndex:
                controller.index.value.clamp(0, _screens.length - 1),
            onDestinationSelected: controller.select,
            destinations: [
              NavigationDestination(
                icon: const Icon(Iconsax.category, color: AppColors.textSecondary),
                selectedIcon: Icon(Iconsax.category5, color: palette.primary),
                label: 'Dashboard',
              ),
              NavigationDestination(
                icon: const Icon(Iconsax.task_square, color: AppColors.textSecondary),
                selectedIcon: Icon(Iconsax.task_square5, color: palette.primary),
                label: 'Audits',
              ),
              NavigationDestination(
                icon: const Icon(
                  Icons.account_circle_outlined,
                  color: AppColors.textSecondary,
                ),
                selectedIcon: Icon(
                  Icons.account_circle,
                  color: palette.primary,
                ),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
