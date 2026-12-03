import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/controllers/dashboard_controller.dart';
import 'package:meepl_air_quality_audit/controllers/navigation_controller.dart';
import 'package:meepl_air_quality_audit/controllers/notification_controller.dart';
import 'package:meepl_air_quality_audit/controllers/profile/profile_controller.dart';

/// Registers all controllers required by [NavigationMenu] and its child tabs.
class NavigationBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<NavigationController>()) {
      Get.put<NavigationController>(NavigationController(), permanent: true);
    }
    if (!Get.isRegistered<AuditController>()) {
      Get.put<AuditController>(AuditController(), permanent: true);
    }
    if (!Get.isRegistered<DashboardController>()) {
      Get.put<DashboardController>(DashboardController(), permanent: true);
    }
    if (!Get.isRegistered<ProfileController>()) {
      Get.put<ProfileController>(ProfileController(), permanent: true);
    }
    if (!Get.isRegistered<NotificationController>()) {
      Get.put<NotificationController>(
        NotificationController(),
        permanent: true,
      );
    }
  }
}
