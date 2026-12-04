import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/controllers/audit_sync_controller.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/controllers/dashboard_controller.dart';
import 'package:meepl_air_quality_audit/controllers/navigation_controller.dart';
import 'package:meepl_air_quality_audit/controllers/site_controller.dart';
import 'package:meepl_air_quality_audit/controllers/theme_controller.dart';
import 'package:meepl_air_quality_audit/data/repositories/audit_repository.dart';
import 'package:meepl_air_quality_audit/data/services/api/audit_api_service.dart';
import 'package:meepl_air_quality_audit/data/services/image_compression_service.dart';
import 'package:meepl_air_quality_audit/data/services/local_file_service.dart';
import 'package:meepl_air_quality_audit/data/services/mock_data_service.dart';
import 'package:meepl_air_quality_audit/data/services/signature_image_service.dart';
import 'package:meepl_air_quality_audit/data/services/validation_service.dart';
import 'package:meepl_air_quality_audit/utils/helpers/network_manager.dart';
import 'package:meepl_air_quality_audit/utils/local_storage/local_database.dart';

class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<NetworkManager>()) {
      Get.put<NetworkManager>(NetworkManager(), permanent: true);
    }
    if (!Get.isRegistered<MockDataService>()) {
      Get.put<MockDataService>(MockDataService(), permanent: true);
    }
    final validation = Get.isRegistered<ValidationService>()
        ? Get.find<ValidationService>()
        : Get.put<ValidationService>(ValidationService(), permanent: true);

    final files = Get.isRegistered<LocalFileService>()
        ? Get.find<LocalFileService>()
        : Get.put<LocalFileService>(LocalFileService(), permanent: true);

    if (!Get.isRegistered<SignatureImageService>()) {
      Get.put<SignatureImageService>(
        SignatureImageService(files),
        permanent: true,
      );
    }

    if (!Get.isRegistered<ImageCompressionService>()) {
      Get.put<ImageCompressionService>(
        ImageCompressionService(files),
        permanent: true,
      );
    }

    final database = Get.isRegistered<LocalDatabase>()
        ? Get.find<LocalDatabase>()
        : Get.put<LocalDatabase>(LocalDatabase(), permanent: true);

    final apiService = Get.isRegistered<AuditApiService>()
        ? Get.find<AuditApiService>()
        : Get.put<AuditApiService>(AuditApiService(), permanent: true);

    if (!Get.isRegistered<AuditRepository>()) {
      Get.put<AuditRepository>(
        AuditRepository(
          database: database,
          apiService: apiService,
          fileService: files,
          validationService: validation,
        ),
        permanent: true,
      );
    }

    if (!Get.isRegistered<ThemeController>()) {
      Get.put<ThemeController>(ThemeController(), permanent: true);
    }
    if (!Get.isRegistered<NavigationController>()) {
      Get.put<NavigationController>(NavigationController(), permanent: true);
    }
    if (!Get.isRegistered<AuditController>()) {
      Get.put<AuditController>(AuditController(), permanent: true);
    }
    if (!Get.isRegistered<AuditSyncController>()) {
      Get.put<AuditSyncController>(AuditSyncController(), permanent: true);
    }
    if (!Get.isRegistered<DashboardController>()) {
      Get.put<DashboardController>(DashboardController(), permanent: true);
    }
    if (!Get.isRegistered<SiteController>()) {
      Get.put<SiteController>(SiteController(), permanent: true);
    }
    if (!Get.isRegistered<DailyDatasheetController>()) {
      Get.put<DailyDatasheetController>(
        DailyDatasheetController(),
        permanent: true,
      );
    }
  }
}
