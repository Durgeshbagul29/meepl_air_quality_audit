import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

/// Horizontal scope selector for [AuditReportScreen] (`all`, `completed`, `draft`, `pending`).
class ReportScopeFilterBar extends StatelessWidget {
  const ReportScopeFilterBar({
    super.key,
    required this.scopes,
    required this.scopeLabels,
    required this.selectedScope,
    required this.onSelected,
  });

  final List<String> scopes;
  final Map<String, String> scopeLabels;
  final String selectedScope;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: AppSizes.cardRadiusSm),
      child: SizedBox(
        height: AppSizes.xxl - AppSizes.xxs,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.md),
          children: [
            for (final s in scopes)
              Padding(
                padding: const EdgeInsets.only(right: AppSizes.sm),
                child: ChoiceChip(
                  label: Text(scopeLabels[s] ?? s),
                  selected: selectedScope == s,
                  selectedColor: palette.primaryLight,
                  labelStyle: TextStyle(
                    fontWeight:
                        selectedScope == s ? FontWeight.w700 : FontWeight.w500,
                    color: selectedScope == s
                        ? palette.primaryDark
                        : AppColors.textSecondary,
                  ),
                  onSelected: (_) => onSelected(s),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
