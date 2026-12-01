import 'package:get/get.dart';

import '../app/routes/route_names.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    Future.delayed(const Duration(milliseconds: 2600), () {
      Get.offAllNamed(RouteNames.main);
    });
  }
}
