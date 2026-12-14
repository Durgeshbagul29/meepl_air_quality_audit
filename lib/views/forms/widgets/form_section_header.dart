import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';

/// Visible section identification: letter, full title, description, status.
class FormSectionHeader extends StatelessWidget {
  const FormSectionHeader({super.key, required this.index, required this.complete, this.trailingNote});
  final int index;
  final bool complete;
  final String? trailingNote;

  @override
  Widget build(BuildContext context) {
    final info = AppConstants.sections[index];
    final palette = AppColors.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.md),
      decoration: BoxDecoration(
        gradient: palette.linearGradient,
        borderRadius: BorderRadius.circular(AppSizes.cardRadiusLg),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.cardRadiusSm,
                  vertical: AppSizes.xs,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppSizes.borderRadiusPill),
                ),
                child: Text(
                  info.label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: palette.primary,
                    fontWeight: FontWeight.w700,
                    fontSize: AppSizes.fontSizeXs,
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSizes.smMd),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.smMd,
                vertical: AppSizes.xsSm,
              ),
              decoration: BoxDecoration(
                color: AppColors.tint(Colors.white, 0.18),
                borderRadius: BorderRadius.circular(AppSizes.borderRadiusPill),
                border: Border.all(color: AppColors.tint(Colors.white, 0.35)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    complete ? Iconsax.tick_circle5 : Iconsax.clock,
                    color: Colors.white,
                    size: AppSizes.iconSm,
                  ),
                  const SizedBox(width: AppSizes.sm),
                  Text(
                    complete ? 'Complete' : 'Incomplete',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: AppSizes.fontSizeXs,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSizes.cardRadiusSm),
        Text(info.title, style: AppTextStyles.h2.copyWith(color: Colors.white)),
        const SizedBox(height: AppSizes.xs),
        Text(info.description, style: const TextStyle(color: Colors.white70, fontSize: AppSizes.fontSizeXs)),
        if (trailingNote != null) ...[
          const SizedBox(height: AppSizes.xsSm),
          Text(trailingNote!, style: const TextStyle(color: Colors.white, fontSize: AppSizes.fontSizeXs, fontWeight: FontWeight.w600)),
        ],
      ]),
    );
  }
}

/// Lays children out in 1 column on phones and 2 columns on wide screens.
class FieldGrid extends StatelessWidget {
  const FieldGrid({super.key, required this.children, this.columns});
  final List<Widget> children;
  final int? columns;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final cols = columns ?? (c.maxWidth >= 640 ? 2 : 1);
      const gap = AppSizes.smMd;
      final w = (c.maxWidth - gap * (cols - 1)) / cols;
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: [for (final ch in children) SizedBox(width: w, child: ch)],
      );
    });
  }
}

class SubHeading extends StatelessWidget {
  const SubHeading(this.text, {super.key});
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: AppSizes.mdLg, bottom: AppSizes.sm),
        child: Text(text, style: AppTextStyles.h3),
      );
}

class InfoBanner extends StatelessWidget {
  const InfoBanner(this.text, {super.key, this.color, this.icon = Iconsax.info_circle});
  final String text;
  final Color? color;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? AppColors.of(context).primary;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: AppSizes.smMd),
      padding: const EdgeInsets.all(AppSizes.smMd),
      decoration: BoxDecoration(
        color: AppColors.tint(effectiveColor, 0.08),
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
        border: Border.all(color: AppColors.tint(effectiveColor, 0.3)),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, size: AppSizes.iconSmMd, color: effectiveColor),
        const SizedBox(width: AppSizes.sm),
        Expanded(child: Text(text, style: const TextStyle(fontSize: AppSizes.fontSizeXs, height: 1.4))),
      ]),
    );
  }
}
