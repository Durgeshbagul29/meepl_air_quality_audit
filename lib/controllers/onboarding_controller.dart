import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/routes/route_names.dart';
import 'package:meepl_air_quality_audit/utils/local_storage/storage_utility.dart';

class OnboardingController extends GetxController {
  static OnboardingController get instance => Get.find();

  static const String firstTimeKey = 'isFirstTime';
  static const int pageCount = 3;

  final PageController pageController = PageController();
  final RxInt currentIndex = 0.obs;

  void updatePageIndicator(int index) {
    currentIndex.value = index;
  }

  void dotNavigationClick(int index) {
    currentIndex.value = index;
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> nextPage() async {
    if (currentIndex.value >= pageCount - 1) {
      try {
        await AppLocalStorage().saveData(firstTimeKey, false);
      } catch (_) {
        // Ignore storage errors in isolated widget tests without platform channels.
      }
      Get.offAllNamed(RouteNames.navigationMenu);
    } else {
      currentIndex.value++;
      pageController.animateToPage(
        currentIndex.value,
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void skipPage() {
    currentIndex.value = pageCount - 1;
    pageController.animateToPage(
      currentIndex.value,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
