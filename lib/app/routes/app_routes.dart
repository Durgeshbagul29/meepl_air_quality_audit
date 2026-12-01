import 'package:get/get.dart';

import '../../controllers/splash_controller.dart';
import '../../views/audits/audit_details_screen.dart';
import '../../views/audits/report_preview_screen.dart';
import '../../views/forms/audit_review_screen.dart';
import '../../views/forms/daily_datasheet_screen.dart';
import '../../views/settings/settings_screen.dart';
import '../../views/shell/main_shell.dart';
import '../../views/splash/splash_screen.dart';
import 'route_names.dart';

class AppRoutes {
  AppRoutes._();

  static final List<GetPage<dynamic>> pages = [
    GetPage(
      name: RouteNames.splash,
      page: () => const SplashScreen(),
      binding: BindingsBuilder(() => Get.put(SplashController())),
    ),
    GetPage(name: RouteNames.main, page: () => const MainShell(), transition: Transition.fadeIn),
    GetPage(name: RouteNames.auditDetails, page: () => const AuditDetailsScreen()),
    GetPage(name: RouteNames.datasheet, page: () => const DailyDatasheetScreen()),
    GetPage(name: RouteNames.review, page: () => const AuditReviewScreen()),
    GetPage(name: RouteNames.reportPreview, page: () => const ReportPreviewScreen()),
    GetPage(name: RouteNames.settings, page: () => const SettingsScreen()),
  ];
}
