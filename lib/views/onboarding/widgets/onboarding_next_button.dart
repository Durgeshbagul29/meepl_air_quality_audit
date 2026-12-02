import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/controllers/onboarding_controller.dart';

class OnboardingNextButton extends StatelessWidget {
  const OnboardingNextButton({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return CircleAvatar(
      radius: 28,
      backgroundColor: palette.primary,
      child: IconButton(
        tooltip: 'Next',
        onPressed: () => OnboardingController.instance.nextPage(),
        icon: const Icon(
          Iconsax.arrow_right_3,
          color: Colors.white,
        ),
      ),
    );
  }
}
