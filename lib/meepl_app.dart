import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/common/widgets/system_ui/app_system_ui_overlay.dart';
import 'package:meepl_air_quality_audit/bindings/general_bindings.dart';
import 'package:meepl_air_quality_audit/controllers/theme_controller.dart';
import 'package:meepl_air_quality_audit/routes/app_route_observer.dart';
import 'package:meepl_air_quality_audit/routes/app_routes.dart';
import 'package:meepl_air_quality_audit/routes/route_names.dart';

class MeeplApp extends StatelessWidget {
  const MeeplApp({
    super.key,
    this.initialRoute = RouteNames.navigationMenu,
  });

  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    final themeController = Get.isRegistered<ThemeController>()
        ? Get.find<ThemeController>()
        : Get.put<ThemeController>(ThemeController(), permanent: true);

    return Obx(
      () => GetMaterialApp(
        title: 'MEEPL Air Quality Audit',
        debugShowCheckedModeBanner: false,
        theme: themeController.themeData,
        themeMode: ThemeMode.light, // light mode only
        builder: (context, child) => AppSystemUiOverlay(
          child: child ?? const SizedBox.shrink(),
        ),
        initialBinding: GeneralBindings(),
        initialRoute: initialRoute,
        getPages: AppRoutes.pages,
        navigatorObservers: <NavigatorObserver>[AppRouteObserver.instance],
        defaultTransition: Transition.cupertino,
      ),
    );
  }
}
