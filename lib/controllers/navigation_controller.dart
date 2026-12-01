import 'package:get/get.dart';

import 'audit_controller.dart';

/// Bottom navigation state. Index 2 ('New Audit') is an action, not a tab.
class NavigationController extends GetxController {
  final index = 0.obs;

  void select(int i) {
    if (i == 2) {
      Get.find<AuditController>().createNewAudit();
      return;
    }
    index.value = i;
  }

  void goToAudits() => index.value = 1;
}
