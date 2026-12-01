import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/controllers/onboarding_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_text.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/common/styles/padding.dart';
import 'package:meepl_air_quality_audit/common/widgets/system_ui/app_system_ui_overlay.dart';
import 'package:meepl_air_quality_audit/views/onboarding/widgets/onboarding_dots_navigation.dart';
import 'package:meepl_air_quality_audit/views/onboarding/widgets/onboarding_next_button.dart';
import 'package:meepl_air_quality_audit/views/onboarding/widgets/onboarding_page_view.dart';
import 'package:meepl_air_quality_audit/views/onboarding/widgets/onboarding_skip_button.dart';
import 'package:meepl_air_quality_audit/views/onboarding/widgets/onboarding_started_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());

    return AppSystemUiOverlay(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Padding(
            padding: AppPadding.screenPadding,
            child: Column(
              children: [
                Expanded(
                  child: PageView(
                    controller: controller.pageController,
                    onPageChanged: controller.updatePageIndicator,
                    children: const [
                      OnboardingPageView(
                        useLogo: true,
                        secondaryIcon: Icons.air_rounded,
                        badgeLabel: AppText.onBoardingBadge1,
                        title: AppText.onBoardingTitle1,
                        subTitle: AppText.onBoardingSubTitle1,
                      ),
                      OnboardingPageView(
                        icon: Icons.fact_check_outlined,
                        secondaryIcon: Icons.analytics_outlined,
                        badgeLabel: AppText.onBoardingBadge2,
                        title: AppText.onBoardingTitle2,
                        subTitle: AppText.onBoardingSubTitle2,
                      ),
                      OnboardingPageView(
                        icon: Icons.draw_outlined,
                        secondaryIcon: Icons.description_outlined,
                        badgeLabel: AppText.onBoardingBadge3,
                        title: AppText.onBoardingTitle3,
                        subTitle: AppText.onBoardingSubTitle3,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSizes.spaceBtwItems),
                const OnboardingDotsNavigation(),
                const SizedBox(height: AppSizes.defaultSpace),
                Obx(
                  () => AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, animation) => FadeTransition(
                      opacity: animation,
                      child: child,
                    ),
                    child: controller.currentIndex.value ==
                            OnboardingController.pageCount - 1
                        ? const KeyedSubtree(
                            key: ValueKey('get_started'),
                            child: OnboardingStartedButton(),
                          )
                        : const Row(
                            key: ValueKey('skip_next'),
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              OnboardingSkipButton(),
                              OnboardingNextButton(),
                            ],
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
