import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/dialogs/confirmation_dialog.dart';
import 'package:meepl_air_quality_audit/controllers/dashboard_controller.dart';
import 'package:meepl_air_quality_audit/controllers/navigation_controller.dart';
import 'package:meepl_air_quality_audit/models/user_model.dart';
import 'package:meepl_air_quality_audit/routes/route_names.dart';

/// Manages Profile screen actions such as the UI-only Logout confirmation flow.
class ProfileController extends GetxController {
  static ProfileController get instance => Get.find<ProfileController>();

  UserModel get user => Get.find<DashboardController>().user;

  /// Prompts the user to confirm logout and navigates back to [RouteNames.login]
  /// when confirmed, clearing the previous navigation stack.
  Future<void> confirmAndLogout() async {
    final confirmed = await ConfirmationDialog.show(
      title: 'Logout',
      message: 'Are you sure you want to logout from your account?',
      confirmLabel: 'Logout',
      cancelLabel: 'Cancel',
      destructive: true,
      icon: Iconsax.logout,
    );

    if (!confirmed) return;
    _performMockLogout();
  }

  /// UI-only demonstration logout: clears the navigation stack and returns to
  /// the Login screen without clearing tokens or calling any backend API.
  void _performMockLogout() {
    if (Get.isRegistered<NavigationController>()) {
      NavigationController.instance.resetIndex();
    }
    Get.offAllNamed(RouteNames.login);
  }
}
