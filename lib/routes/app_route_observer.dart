import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/controllers/navigation_controller.dart';
import 'package:meepl_air_quality_audit/routes/route_names.dart';

/// Tracks active routes on the current [Navigator] so back-navigation handlers
/// can return to an existing [RouteNames.navigationMenu] without duplicating it.
class AppRouteObserver extends NavigatorObserver {
  AppRouteObserver._();

  static final AppRouteObserver instance = AppRouteObserver._();

  final List<Route<dynamic>> _routes = <Route<dynamic>>[];

  bool hasRoute(String routeName) {
    _pruneStale(navigator);
    return _routes.any((r) => r.settings.name == routeName);
  }

  String? get currentRouteName {
    _pruneStale(navigator);
    if (_routes.isEmpty) return null;
    return _routes.last.settings.name;
  }

  String? get previousRouteName {
    _pruneStale(navigator);
    if (_routes.length < 2) return null;
    return _routes[_routes.length - 2].settings.name;
  }

  int countRoutes(String routeName) {
    _pruneStale(navigator);
    return _routes.where((r) => r.settings.name == routeName).length;
  }

  void _pruneStale(NavigatorState? activeNavigator) {
    if (activeNavigator == null) {
      _routes.clear();
      return;
    }
    _routes.removeWhere(
      (r) => r.navigator == null || r.navigator != activeNavigator,
    );
  }

  void _resetExitConfirmationIfRegistered() {
    if (Get.isRegistered<NavigationController>()) {
      Get.find<NavigationController>().resetExitConfirmation();
    }
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    _pruneStale(route.navigator ?? navigator);
    if (!_routes.contains(route)) {
      _routes.add(route);
    }
    _resetExitConfirmationIfRegistered();
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    _routes.remove(route);
    _pruneStale(route.navigator ?? navigator);
    _resetExitConfirmationIfRegistered();
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didRemove(route, previousRoute);
    _routes.remove(route);
    _pruneStale(route.navigator ?? navigator);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    if (oldRoute != null) {
      final idx = _routes.indexOf(oldRoute);
      if (idx != -1) {
        if (newRoute != null) {
          _routes[idx] = newRoute;
        } else {
          _routes.removeAt(idx);
        }
      } else if (newRoute != null) {
        _routes.add(newRoute);
      }
    } else if (newRoute != null) {
      _routes.add(newRoute);
    }
    _pruneStale(newRoute?.navigator ?? oldRoute?.navigator ?? navigator);
    _resetExitConfirmationIfRegistered();
  }
}
