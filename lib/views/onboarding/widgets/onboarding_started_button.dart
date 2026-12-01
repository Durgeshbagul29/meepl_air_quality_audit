import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/controllers/onboarding_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_text.dart';

class OnboardingStartedButton extends StatelessWidget {
  const OnboardingStartedButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => OnboardingController.instance.nextPage(),
        child: const Text(AppText.getStarted),
      ),
    );
  }
}
