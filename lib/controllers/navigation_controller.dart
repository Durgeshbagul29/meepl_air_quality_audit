import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/routes/app_route_observer.dart';
import 'package:meepl_air_quality_audit/routes/route_names.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/popups/loaders.dart';

/// Centralized bottom navigation and Android back-navigation state.
///
/// Tab index 2 ('New Audit') is a push action rather than a persistent tab.
class NavigationController extends GetxController {
  static NavigationController get instance =>
      Get.isRegistered<NavigationController>()
          ? Get.find<NavigationController>()
          : Get.put<NavigationController>(
              NavigationController(),
              permanent: true,
            );

  static const int dashboardIndex = 0;
  static const int auditsIndex = 1;
  static const int newAuditActionIndex = 2;
  static const int profileIndex = 3;

  static const Duration exitConfirmationDuration = Duration(seconds: 2);
  static const String exitPromptMessage = 'Press back again to exit the app.';

  final RxInt index = dashboardIndex.obs;

  /// Overridable exit callback for testing; defaults to [SystemNavigator.pop].
  Future<void> Function() onExitApp = SystemNavigator.pop;

  bool _exitConfirmationPending = false;
  bool _isExiting = false;
  bool _isReturningToDashboard = false;
  Timer? _exitTimer;
  Timer? _exitCooldownTimer;

  bool get isExitConfirmationPending => _exitConfirmationPending;
  bool get isOnDashboard => index.value == dashboardIndex;

  void select(int i) {
    resetExitConfirmation(hideSnackbar: true);
    if (i == newAuditActionIndex) {
      Get.find<AuditController>().createNewAudit(fromMainMenu: true);
      return;
    }
    if (i < dashboardIndex || i > profileIndex) return;
    index.value = i;
  }

  void goToAudits() {
    resetExitConfirmation(hideSnackbar: true);
    index.value = auditsIndex;
  }

  void resetIndex() {
    resetExitConfirmation(hideSnackbar: true);
    index.value = dashboardIndex;
  }

  /// Clears any pending double-back exit confirmation and optionally hides the
  /// active exit snackbar.
  void resetExitConfirmation({
    BuildContext? context,
    bool hideSnackbar = false,
  }) {
    _exitTimer?.cancel();
    _exitTimer = null;
    _exitConfirmationPending = false;
    if (hideSnackbar) {
      _clearVisibleSnackBar(context);
    }
  }

  /// Handles back navigation inside [NavigationMenu].
  ///
  /// - Closes an open drawer if present.
  /// - From any non-Dashboard tab, switches directly to Dashboard (tab 0).
  /// - On Dashboard, requires two back presses within 2 seconds to exit.
  void handleMenuBackPress(BuildContext context) {
    final scaffoldState = Scaffold.maybeOf(context);
    if (scaffoldState != null && scaffoldState.isDrawerOpen) {
      scaffoldState.closeDrawer();
      resetExitConfirmation(context: context, hideSnackbar: true);
      return;
    }

    if (!isOnDashboard) {
      resetIndex();
      _clearVisibleSnackBar(context);
      return;
    }

    if (_isExiting) return;

    if (_exitConfirmationPending) {
      resetExitConfirmation(context: context, hideSnackbar: true);
      _isExiting = true;
      _exitCooldownTimer?.cancel();
      _exitCooldownTimer = Timer(const Duration(milliseconds: 500), () {
        _isExiting = false;
        _exitCooldownTimer = null;
      });
      onExitApp();
      return;
    }

    _exitConfirmationPending = true;
    _exitTimer?.cancel();
    _exitTimer = Timer(exitConfirmationDuration, () {
      _exitConfirmationPending = false;
      _exitTimer = null;
    });
    _showExitSnackBar(context);
  }

  /// Returns directly to Dashboard without accumulating duplicate routes.
  void returnToDashboard({BuildContext? context}) {
    if (_isReturningToDashboard) return;
    _isReturningToDashboard = true;
    try {
      resetExitConfirmation(context: context, hideSnackbar: true);
      index.value = dashboardIndex;
      if (AppRouteObserver.instance.hasRoute(RouteNames.navigationMenu)) {
        Get.until(
          (route) => route.settings.name == RouteNames.navigationMenu,
        );
      } else {
        Get.offAllNamed(RouteNames.navigationMenu);
      }
    } finally {
      _isReturningToDashboard = false;
    }
  }

  void _clearVisibleSnackBar(BuildContext? context) {
    AppLoaders.hideSnackBar();
    final targetContext = context ?? Get.context;
    if (targetContext != null && targetContext.mounted) {
      ScaffoldMessenger.maybeOf(targetContext)?.clearSnackBars();
    }
  }

  void _showExitSnackBar(BuildContext context) {
    AppLoaders.hideSnackBar();
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;

    final theme = Theme.of(context);
    final palette = AppColors.of(context);

    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        duration: exitConfirmationDuration,
        backgroundColor: palette.textPrimary,
        elevation: 4,
        margin: const EdgeInsets.fromLTRB(
          AppSizes.md,
          0,
          AppSizes.md,
          AppSizes.md,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
        ),
        content: Row(
          children: [
            const Icon(
              Iconsax.info_circle,
              color: AppColors.white,
              size: 20,
            ),
            const SizedBox(width: AppSizes.sm),
            Expanded(
              child: Text(
                exitPromptMessage,
                style: (theme.textTheme.bodyMedium ?? const TextStyle())
                    .copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onClose() {
    _exitTimer?.cancel();
    _exitTimer = null;
    _exitCooldownTimer?.cancel();
    _exitCooldownTimer = null;
    _exitConfirmationPending = false;
    _isExiting = false;
    super.onClose();
  }
}
