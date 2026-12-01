import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/controllers/navigation_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/views/audits/audit_list_screen.dart';
import 'package:meepl_air_quality_audit/views/dashboard/dashboard_screen.dart';
import 'package:meepl_air_quality_audit/views/profile/profile_screen.dart';

/// Hosts bottom-navigation tabs: Dashboard, Audits, New Audit (action), Profile.
class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  static const List<Widget> _screens = <Widget>[
    DashboardScreen(),
    AuditListScreen(),
    SizedBox.shrink(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = NavigationController.instance;
    final palette = AppColors.of(context);

    return Scaffold(
      backgroundColor: palette.background,
      body: Obx(() {
        final safeIndex =
            controller.index.value.clamp(0, _screens.length - 1);
        return IndexedStack(
          index: safeIndex,
          children: _screens,
        );
      }),
      bottomNavigationBar: Obx(
        () => NavigationBar(
          selectedIndex:
              controller.index.value.clamp(0, _screens.length - 1),
          onDestinationSelected: controller.select,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard),
              label: 'Dashboard',
            ),
            NavigationDestination(
              icon: Icon(Icons.fact_check_outlined),
              selectedIcon: Icon(Icons.fact_check),
              label: 'Audits',
            ),
            NavigationDestination(
              icon: Icon(Icons.add_circle_outline),
              selectedIcon: Icon(Icons.add_circle),
              label: 'New Audit',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
