import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/controllers/onboarding_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_text.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';

class OnboardingSkipButton extends StatelessWidget {
  const OnboardingSkipButton({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => OnboardingController.instance.skipPage(),
      child: Text(
        AppText.skip,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
