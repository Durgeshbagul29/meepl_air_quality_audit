import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/controllers/navigation_controller.dart';

/// Supported centralized back-navigation behaviors.
enum AppBackBehavior {
  /// Root navigation menu: non-Dashboard tabs jump to Dashboard; Dashboard uses
  /// double-press-to-exit with a 2-second confirmation snackbar.
  mainMenuShell,

  /// Menu-accessible child screen: back always returns directly to Dashboard.
  returnToDashboard,
}

/// Centralized [PopScope] wrapper that delegates Android back button and
/// predictive/gesture back events to [NavigationController].
class AppBackScope extends StatelessWidget {
  const AppBackScope({
    super.key,
    required this.behavior,
    required this.child,
    this.enabled = true,
  });

  const AppBackScope.mainMenuShell({
    super.key,
    required this.child,
  })  : behavior = AppBackBehavior.mainMenuShell,
        enabled = true;

  const AppBackScope.returnToDashboard({
    super.key,
    required this.child,
    this.enabled = true,
  }) : behavior = AppBackBehavior.returnToDashboard;

  final AppBackBehavior behavior;
  final bool enabled;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;

    return PopScope<Object?>(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (didPop) return;

        // Ignore duplicate pop events if this route is no longer topmost
        // (for instance while an exit transition is already in progress).
        final route = ModalRoute.of(context);
        if (route != null && !route.isCurrent) return;

        final nav = NavigationController.instance;
        switch (behavior) {
          case AppBackBehavior.mainMenuShell:
            nav.handleMenuBackPress(context);
            break;
          case AppBackBehavior.returnToDashboard:
            nav.returnToDashboard(context: context);
            break;
        }
      },
      child: child,
    );
  }
}
