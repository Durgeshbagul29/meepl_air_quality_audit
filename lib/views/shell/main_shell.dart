import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/navigation_controller.dart';
import '../audits/audit_list_screen.dart';
import '../dashboard/dashboard_screen.dart';
import '../profile/profile_screen.dart';

/// Hosts the bottom navigation: Dashboard, Audits, New Audit (action), Profile.
class MainShell extends StatelessWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = Get.find<NavigationController>();
    return Obx(() => Scaffold(
          body: IndexedStack(
            index: nav.index.value,
            children: const [DashboardScreen(), AuditListScreen(), SizedBox.shrink(), ProfileScreen()],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: nav.index.value,
            onDestinationSelected: nav.select,
            destinations: const [
              NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: 'Dashboard'),
              NavigationDestination(icon: Icon(Icons.fact_check_outlined), selectedIcon: Icon(Icons.fact_check), label: 'Audits'),
              NavigationDestination(icon: Icon(Icons.add_circle_outline), selectedIcon: Icon(Icons.add_circle), label: 'New Audit'),
              NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
            ],
          ),
        ));
  }
}
