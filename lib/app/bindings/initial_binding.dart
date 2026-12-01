import 'package:get/get.dart';

import '../../controllers/audit_controller.dart';
import '../../controllers/dashboard_controller.dart';
import '../../controllers/daily_datasheet_controller.dart';
import '../../controllers/navigation_controller.dart';
import '../../controllers/site_controller.dart';
import '../../services/local_file_service.dart';
import '../../services/mock_data_service.dart';
import '../../services/signature_image_service.dart';
import '../../services/validation_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<MockDataService>(MockDataService(), permanent: true);
    Get.put<ValidationService>(ValidationService(), permanent: true);
    final files = Get.put<LocalFileService>(LocalFileService(), permanent: true);
    Get.put<SignatureImageService>(SignatureImageService(files), permanent: true);
    Get.put<NavigationController>(NavigationController(), permanent: true);
    Get.put<AuditController>(AuditController(), permanent: true);
    Get.put<DashboardController>(DashboardController(), permanent: true);
    Get.put<SiteController>(SiteController(), permanent: true);
    Get.put<DailyDatasheetController>(DailyDatasheetController(), permanent: true);
  }
}
