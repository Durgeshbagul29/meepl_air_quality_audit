import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/common/widgets/navigation/app_back_button.dart';
import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/controllers/navigation_controller.dart';
import 'package:meepl_air_quality_audit/meepl_app.dart';
import 'package:meepl_air_quality_audit/routes/app_route_observer.dart';
import 'package:meepl_air_quality_audit/routes/route_names.dart';
import 'package:meepl_air_quality_audit/utils/popups/loaders.dart';
import 'package:meepl_air_quality_audit/utils/popups/widgets/slide_toast_widget.dart';

void main() {
  late int platformPopCount;

  setUp(() {
    platformPopCount = 0;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'SystemNavigator.pop') {
        platformPopCount++;
      }
      return null;
    });
  });

  tearDown(() {
    AppLoaders.hideSnackBar();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
    Get.reset();
  });

  Future<void> triggerSystemBack(WidgetTester tester) async {
    await tester.binding.handlePopRoute();
    await tester.pump();
  }

  testWidgets(
      'Pressing back on Audits or Profile navigates directly to Dashboard',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MeeplApp(initialRoute: RouteNames.navigationMenu),
    );
    await tester.pumpAndSettle();

    final nav = NavigationController.instance;
    expect(nav.index.value, NavigationController.dashboardIndex);

    // Switch Dashboard -> Audits -> Profile.
    await tester.tap(find.text('Audits'));
    await tester.pumpAndSettle();
    expect(nav.index.value, NavigationController.auditsIndex);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(nav.index.value, NavigationController.profileIndex);

    // Back from Profile must jump straight to Dashboard (not Audits).
    await triggerSystemBack(tester);
    await tester.pumpAndSettle();
    expect(nav.index.value, NavigationController.dashboardIndex);
    expect(platformPopCount, 0);
    expect(find.text(NavigationController.exitPromptMessage), findsNothing);

    // Also verify Audits -> Back -> Dashboard.
    await tester.tap(find.text('Audits'));
    await tester.pumpAndSettle();
    expect(nav.index.value, NavigationController.auditsIndex);

    await triggerSystemBack(tester);
    await tester.pumpAndSettle();
    expect(nav.index.value, NavigationController.dashboardIndex);
    expect(platformPopCount, 0);
    expect(AppRouteObserver.instance.countRoutes(RouteNames.navigationMenu), 1);
  });

  testWidgets(
      'Pressing back on Settings opened from Profile returns directly to Dashboard without duplicate routes',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MeeplApp(initialRoute: RouteNames.navigationMenu),
    );
    await tester.pumpAndSettle();

    final nav = NavigationController.instance;

    // Navigate to Profile tab -> Settings & About.
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings & About'));
    await tester.pumpAndSettle();

    expect(find.text('Theme Colour'), findsOneWidget);
    expect(AppRouteObserver.instance.currentRouteName, RouteNames.settings);

    // Pressing back on Settings returns directly to Dashboard (tab 0).
    await triggerSystemBack(tester);
    await tester.pumpAndSettle();

    expect(nav.index.value, NavigationController.dashboardIndex);
    expect(
      AppRouteObserver.instance.currentRouteName,
      RouteNames.navigationMenu,
    );
    expect(AppRouteObserver.instance.countRoutes(RouteNames.navigationMenu), 1);
    expect(platformPopCount, 0);
  });

  testWidgets(
      'Pressing back on New Audit opened from main menu returns directly to Dashboard',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MeeplApp(initialRoute: RouteNames.navigationMenu),
    );
    await tester.pumpAndSettle();

    final nav = NavigationController.instance;

    // Start from Profile tab, then open New Audit from main navigation menu.
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(nav.index.value, NavigationController.profileIndex);

    await tester.tap(find.text('New Audit'));
    await tester.pumpAndSettle();
    expect(AppRouteObserver.instance.currentRouteName, RouteNames.datasheet);

    // Pressing back returns directly to Dashboard (not Profile).
    await triggerSystemBack(tester);
    await tester.pumpAndSettle();

    expect(nav.index.value, NavigationController.dashboardIndex);
    expect(
      AppRouteObserver.instance.currentRouteName,
      RouteNames.navigationMenu,
    );
    expect(AppRouteObserver.instance.countRoutes(RouteNames.navigationMenu), 1);
    expect(platformPopCount, 0);
  });

  testWidgets(
      'Dashboard double-press-to-exit shows Snackbar once and exits within 2 seconds',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MeeplApp(initialRoute: RouteNames.navigationMenu),
    );
    await tester.pumpAndSettle();

    final nav = NavigationController.instance;
    expect(nav.index.value, NavigationController.dashboardIndex);

    // 1st back press on Dashboard -> shows Snackbar, does NOT exit.
    await triggerSystemBack(tester);
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(SlideToastWidget), findsOneWidget);
    expect(find.text(NavigationController.exitPromptMessage), findsOneWidget);
    expect(nav.isExitConfirmationPending, isTrue);
    expect(platformPopCount, 0);

    // 2nd back press within 2 seconds -> exits the app.
    await tester.pump(const Duration(milliseconds: 800));
    await triggerSystemBack(tester);
    await tester.pump();

    expect(platformPopCount, 1);
    expect(nav.isExitConfirmationPending, isFalse);

    // Flush exit cooldown timer cleanly before teardown.
    await tester.pump(const Duration(milliseconds: 600));
  });

  testWidgets(
      'Dashboard exit confirmation resets after 2 seconds and shows Snackbar again on next back press',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MeeplApp(initialRoute: RouteNames.navigationMenu),
    );
    await tester.pumpAndSettle();

    final nav = NavigationController.instance;

    // 1st back press.
    await triggerSystemBack(tester);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text(NavigationController.exitPromptMessage), findsOneWidget);
    expect(nav.isExitConfirmationPending, isTrue);
    expect(platformPopCount, 0);

    // Wait past the 2-second confirmation window.
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(nav.isExitConfirmationPending, isFalse);
    expect(platformPopCount, 0);

    // Next back press must show Snackbar again rather than exiting.
    await triggerSystemBack(tester);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(SlideToastWidget), findsOneWidget);
    expect(find.text(NavigationController.exitPromptMessage), findsOneWidget);
    expect(nav.isExitConfirmationPending, isTrue);
    expect(platformPopCount, 0);

    // Let the 2s timer finish cleanly before widget tree disposal checks.
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  });

  testWidgets(
      'Switching tabs after 1st Dashboard back press resets exit confirmation',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MeeplApp(initialRoute: RouteNames.navigationMenu),
    );
    await tester.pumpAndSettle();

    final nav = NavigationController.instance;

    // 1st back press on Dashboard.
    await triggerSystemBack(tester);
    await tester.pump(const Duration(milliseconds: 100));
    expect(nav.isExitConfirmationPending, isTrue);

    // Switch to Audits tab before 2s expires -> resets exit confirmation.
    await tester.tap(find.text('Audits'));
    await tester.pumpAndSettle();
    expect(nav.index.value, NavigationController.auditsIndex);
    expect(nav.isExitConfirmationPending, isFalse);

    // Back from Audits returns to Dashboard without exiting.
    await triggerSystemBack(tester);
    await tester.pumpAndSettle();
    expect(nav.index.value, NavigationController.dashboardIndex);
    expect(platformPopCount, 0);
    expect(nav.isExitConfirmationPending, isFalse);
  });

  testWidgets(
      'Rapid repeated back presses do not queue duplicate Snackbars or duplicate routes',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MeeplApp(initialRoute: RouteNames.navigationMenu),
    );
    await tester.pumpAndSettle();

    // Open Settings and trigger rapid double back press.
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings & About'));
    await tester.pumpAndSettle();

    await triggerSystemBack(tester);
    await triggerSystemBack(tester);
    await tester.pumpAndSettle();

    expect(
      AppRouteObserver.instance.currentRouteName,
      RouteNames.navigationMenu,
    );
    expect(AppRouteObserver.instance.countRoutes(RouteNames.navigationMenu), 1);
    expect(platformPopCount, 0);

    // Rapid triple back press on Dashboard triggers exit once without extra snackbars.
    await triggerSystemBack(tester);
    await tester.pump(const Duration(milliseconds: 50));
    expect(find.byType(SlideToastWidget), findsOneWidget);

    await triggerSystemBack(tester);
    await triggerSystemBack(tester);
    await tester.pump();
    expect(platformPopCount, 1);

    await tester.pump(const Duration(milliseconds: 600));
  });

  testWidgets(
      'Modal bottom sheet closes on back press without changing tab or exiting',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MeeplApp(initialRoute: RouteNames.navigationMenu),
    );
    await tester.pumpAndSettle();

    final nav = NavigationController.instance;
    await tester.tap(find.text('Audits'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Filters'));
    await tester.pumpAndSettle();
    expect(find.text('Filter audits'), findsOneWidget);

    // Back closes the modal bottom sheet first, staying on Audits tab.
    await triggerSystemBack(tester);
    await tester.pumpAndSettle();
    expect(find.text('Filter audits'), findsNothing);
    expect(nav.index.value, NavigationController.auditsIndex);
    expect(platformPopCount, 0);

    // Next back returns from Audits to Dashboard.
    await triggerSystemBack(tester);
    await tester.pumpAndSettle();
    expect(nav.index.value, NavigationController.dashboardIndex);
    expect(platformPopCount, 0);
  });

  testWidgets(
      'Deep-linked Settings route falls back to Dashboard without exiting app',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MeeplApp(initialRoute: RouteNames.settings),
    );
    await tester.pumpAndSettle();

    expect(find.text('Theme Colour'), findsOneWidget);

    await triggerSystemBack(tester);
    await tester.pumpAndSettle();

    expect(NavigationController.instance.index.value, 0);
    expect(
      AppRouteObserver.instance.currentRouteName,
      RouteNames.navigationMenu,
    );
    expect(AppRouteObserver.instance.countRoutes(RouteNames.navigationMenu), 1);
    expect(platformPopCount, 0);
  });

  testWidgets(
      'AuditDetails -> Edit Audit preserves back navigation to AuditDetails',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MeeplApp(initialRoute: RouteNames.navigationMenu),
    );
    await tester.pumpAndSettle();

    final audits = Get.find<AuditController>();
    final targetAudit = audits.audits.first;
    final editLabel =
        targetAudit.isDraftLike ? 'Continue Draft' : 'Edit Audit';
    audits.openDetails(targetAudit);
    await tester.pumpAndSettle();
    expect(AppRouteObserver.instance.currentRouteName, RouteNames.auditDetails);

    final editFinder = find.text(editLabel);
    await tester.scrollUntilVisible(
      editFinder,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(editFinder);
    await tester.pumpAndSettle();
    expect(AppRouteObserver.instance.currentRouteName, RouteNames.datasheet);

    await triggerSystemBack(tester);
    await tester.pumpAndSettle();
    expect(AppRouteObserver.instance.currentRouteName, RouteNames.auditDetails);
    expect(platformPopCount, 0);
  });

  testWidgets(
      'Pushed screens display iOS-style rounded AppBackButton and preserve back navigation',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MeeplApp(initialRoute: RouteNames.navigationMenu),
    );
    await tester.pumpAndSettle();

    final nav = NavigationController.instance;
    final audits = Get.find<AuditController>();

    // Settings screen opened from Profile uses AppBackButton with iOS rounded icon.
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings & About'));
    await tester.pumpAndSettle();

    expect(find.byType(AppBackButton), findsOneWidget);
    expect(find.byIcon(Icons.arrow_back_ios_new_rounded), findsOneWidget);
    expect(find.byIcon(Icons.arrow_back), findsNothing);
    expect(tester.getSize(find.byType(AppBackButton)).width, greaterThanOrEqualTo(44));
    expect(tester.getSize(find.byType(AppBackButton)).height, greaterThanOrEqualTo(44));

    // Tapping AppBackButton on Settings returns directly to Dashboard.
    await tester.tap(find.byType(AppBackButton));
    await tester.pumpAndSettle();
    expect(nav.index.value, NavigationController.dashboardIndex);
    expect(AppRouteObserver.instance.currentRouteName, RouteNames.navigationMenu);

    // AuditDetails -> ReportPreview -> Back -> AuditDetails -> Back -> Dashboard.
    final targetAudit = audits.audits.first;
    audits.openDetails(targetAudit);
    await tester.pumpAndSettle();
    expect(find.byType(AppBackButton), findsOneWidget);
    expect(find.byIcon(Icons.arrow_back_ios_new_rounded), findsOneWidget);
    expect(find.byIcon(Icons.arrow_back), findsNothing);

    audits.openReport(targetAudit);
    await tester.pumpAndSettle();
    expect(find.byType(AppBackButton), findsOneWidget);
    expect(find.byIcon(Icons.arrow_back_ios_new_rounded), findsOneWidget);
    expect(find.byIcon(Icons.arrow_back), findsNothing);

    await tester.tap(find.byType(AppBackButton));
    await tester.pumpAndSettle();
    expect(AppRouteObserver.instance.currentRouteName, RouteNames.auditDetails);

    await tester.tap(find.byType(AppBackButton));
    await tester.pumpAndSettle();
    expect(AppRouteObserver.instance.currentRouteName, RouteNames.navigationMenu);

    // New Audit opened from main menu shows AppBackButton and returns to Dashboard.
    await tester.tap(find.text('New Audit'));
    await tester.pumpAndSettle();
    expect(AppRouteObserver.instance.currentRouteName, RouteNames.datasheet);
    expect(find.byType(AppBackButton), findsOneWidget);
    expect(find.byIcon(Icons.arrow_back_ios_new_rounded), findsOneWidget);

    await tester.tap(find.byType(AppBackButton));
    await tester.pumpAndSettle();
    expect(nav.index.value, NavigationController.dashboardIndex);
    expect(AppRouteObserver.instance.currentRouteName, RouteNames.navigationMenu);
  });
}
