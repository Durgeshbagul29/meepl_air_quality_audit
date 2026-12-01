import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/controllers/dashboard_controller.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/controllers/navigation_controller.dart';
import 'package:meepl_air_quality_audit/controllers/site_controller.dart';
import 'package:meepl_air_quality_audit/controllers/theme_controller.dart';
import 'package:meepl_air_quality_audit/data/services/local_file_service.dart';
import 'package:meepl_air_quality_audit/data/services/mock_data_service.dart';
import 'package:meepl_air_quality_audit/data/services/signature_image_service.dart';
import 'package:meepl_air_quality_audit/data/services/validation_service.dart';
import 'package:meepl_air_quality_audit/utils/helpers/network_manager.dart';

class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<NetworkManager>(NetworkManager(), permanent: true);
    Get.put<MockDataService>(MockDataService(), permanent: true);
    Get.put<ValidationService>(ValidationService(), permanent: true);
    final files = Get.put<LocalFileService>(LocalFileService(), permanent: true);
    Get.put<SignatureImageService>(SignatureImageService(files), permanent: true);
    if (!Get.isRegistered<ThemeController>()) {
      Get.put<ThemeController>(ThemeController(), permanent: true);
    }
    Get.put<NavigationController>(NavigationController(), permanent: true);
    Get.put<AuditController>(AuditController(), permanent: true);
    Get.put<DashboardController>(DashboardController(), permanent: true);
    Get.put<SiteController>(SiteController(), permanent: true);
    Get.put<DailyDatasheetController>(DailyDatasheetController(), permanent: true);
  }
}
