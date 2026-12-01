import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/controllers/onboarding_controller.dart';

class OnboardingDotsNavigation extends StatelessWidget {
  const OnboardingDotsNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = OnboardingController.instance;
    return SmoothPageIndicator(
      controller: controller.pageController,
      onDotClicked: controller.dotNavigationClick,
      count: OnboardingController.pageCount,
      effect: const ExpandingDotsEffect(
        dotHeight: 6,
        dotWidth: 8,
        activeDotColor: AppColors.primary,
        dotColor: AppColors.lightGreen,
      ),
    );
  }
}
