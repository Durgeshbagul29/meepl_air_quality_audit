import 'package:get/get.dart';

import '../utils/app_constants.dart';

/// Option lists and Section A helpers (master data would come from an API later).
class SiteController extends GetxController {
  List<String> get wards => AppConstants.wards;
  List<String> get auditTypes => AppConstants.auditTypes;
  List<String> get weatherOptions => AppConstants.weather;
}
