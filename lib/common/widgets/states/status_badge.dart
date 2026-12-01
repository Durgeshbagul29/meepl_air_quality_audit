import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge(this.status, {super.key, this.color});
  final String status;
  final Color? color;

  static Color colorFor(String s) {
    switch (s) {
      case AppConstants.stCompleted:
        return AppColors.success;
      case AppConstants.stSubmitted:
        return AppColors.darkGreen;
      case AppConstants.stInProgress:
        return AppColors.warning;
      case AppConstants.stDraft:
        return AppColors.textSecondary;
      case 'Signed':
        return AppColors.success;
      case 'Pending':
        return AppColors.warning;
      default:
        return AppColors.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = color ?? colorFor(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.tint(c, 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.tint(c, 0.35)),
      ),
      child: Text(status, style: TextStyle(color: c, fontSize: 12, fontWeight: FontWeight.w600)),
    );
  }
}
