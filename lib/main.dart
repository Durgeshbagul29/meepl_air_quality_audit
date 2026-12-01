import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'package:meepl_air_quality_audit/meepl_app.dart';
import 'package:meepl_air_quality_audit/routes/route_names.dart';
import 'package:meepl_air_quality_audit/controllers/onboarding_controller.dart';
import 'package:meepl_air_quality_audit/controllers/theme_controller.dart';
import 'package:meepl_air_quality_audit/utils/local_storage/storage_utility.dart';
import 'package:meepl_air_quality_audit/common/widgets/system_ui/app_system_ui_overlay.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Enable edge-to-edge system bars matching Android MainActivity configuration.
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(AppSystemUiOverlay.getOverlayStyle());

  await GetStorage.init();
  Get.put<ThemeController>(ThemeController(), permanent: true);

  final storage = AppLocalStorage();
  await storage.writeIfNull(OnboardingController.firstTimeKey, true);
  final isFirstTime = storage.readData<bool>(OnboardingController.firstTimeKey) == true;

  runApp(
    MeeplApp(
      initialRoute:
          isFirstTime ? RouteNames.onboarding : RouteNames.navigationMenu,
    ),
  );
}
