import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';

class FormNavigationBar extends StatelessWidget {
  const FormNavigationBar({
    super.key,
    required this.index,
    required this.count,
    required this.onPrevious,
    required this.onNext,
    required this.onSaveDraft,
  });
  final int index;
  final int count;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onSaveDraft;

  @override
  Widget build(BuildContext context) {
    final last = index == count - 1;
    return Material(
      color: Colors.white,
      elevation: 8,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
          child: Row(children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: index == 0 ? null : onPrevious,
                icon: const Icon(Iconsax.arrow_left_2),
                label: const Text('Previous'),
              ),
            ),
            const SizedBox(width: 8),
            IconButton.outlined(
              tooltip: 'Save Draft',
              onPressed: onSaveDraft,
              icon: Icon(Iconsax.save_2, color: AppColors.of(context).primary),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: onNext,
                iconAlignment: last ? IconAlignment.start : IconAlignment.end,
                label: Text(last ? 'Review' : 'Next'),
                icon: Icon(last ? Iconsax.task_square : Iconsax.arrow_right_3),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
