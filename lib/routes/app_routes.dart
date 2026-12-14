import 'package:flutter/animation.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/bindings/navigation_binding.dart';
import 'package:meepl_air_quality_audit/navigation_menu.dart';
import 'package:meepl_air_quality_audit/routes/route_names.dart';
import 'package:meepl_air_quality_audit/views/audits/audit_details_screen.dart';
import 'package:meepl_air_quality_audit/views/audits/audit_report_screen.dart';
import 'package:meepl_air_quality_audit/views/audits/draft_audits_screen.dart';
import 'package:meepl_air_quality_audit/views/audits/report_preview_screen.dart';
import 'package:meepl_air_quality_audit/views/auth/login_screen.dart';
import 'package:meepl_air_quality_audit/views/forms/audit_review/audit_review_screen.dart';
import 'package:meepl_air_quality_audit/views/forms/daily_datasheet/daily_datasheet_screen.dart';
import 'package:meepl_air_quality_audit/views/notification/notification_screen.dart';
import 'package:meepl_air_quality_audit/views/onboarding/onboarding_screen.dart';
import 'package:meepl_air_quality_audit/views/settings/settings_screen.dart';

class AppRoutes {
  AppRoutes._();

  static final List<GetPage<dynamic>> pages = [
    GetPage(
      name: RouteNames.onboarding,
      page: () => const OnboardingScreen(),
      opaque: true,
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: RouteNames.login,
      page: () => const LoginScreen(),
      opaque: true,
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: RouteNames.navigationMenu,
      page: () => const NavigationMenu(),
      binding: NavigationBinding(),
      opaque: true,
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: RouteNames.auditDetails,
      page: () => const AuditDetailsScreen(),
      opaque: true,
    ),
    GetPage(
      name: RouteNames.datasheet,
      page: () => const DailyDatasheetScreen(),
      opaque: true,
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    ),
    GetPage(
      name: RouteNames.review,
      page: () => const AuditReviewScreen(),
      opaque: true,
    ),
    GetPage(
      name: RouteNames.reportPreview,
      page: () => const ReportPreviewScreen(),
      opaque: true,
    ),
    GetPage(
      name: RouteNames.settings,
      page: () => const SettingsScreen(),
      opaque: true,
    ),
    GetPage(
      name: RouteNames.notifications,
      page: () => const NotificationScreen(),
      opaque: true,
    ),
    GetPage(
      name: RouteNames.draftAudits,
      page: () => const DraftAuditsScreen(),
      opaque: true,
    ),
    GetPage(
      name: RouteNames.auditReport,
      page: () => const AuditReportScreen(),
      opaque: true,
    ),
  ];
}
