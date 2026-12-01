import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';

/// Bottom navigation state. Index 2 ('New Audit') is an action, not a tab.
class NavigationController extends GetxController {
  static NavigationController get instance =>
      Get.isRegistered<NavigationController>()
          ? Get.find<NavigationController>()
          : Get.put<NavigationController>(NavigationController(), permanent: true);

  final RxInt index = 0.obs;

  void select(int i) {
    if (i == 2) {
      Get.find<AuditController>().createNewAudit();
      return;
    }
    if (i < 0 || i > 3) return;
    index.value = i;
  }

  void goToAudits() => index.value = 1;

  void resetIndex() => index.value = 0;
}
