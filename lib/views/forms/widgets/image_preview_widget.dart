import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/data/services/local_file_service.dart';

/// Shows a local image file via Image.file, or a safe placeholder when the
/// path is missing / the file is unavailable or corrupt.
class ImagePreviewWidget extends StatelessWidget {
  const ImagePreviewWidget({
    super.key,
    required this.path,
    this.height = AppSizes.shimmerHeight,
    this.placeholderText = 'No image',
    this.whiteBackground = true,
    this.fit = BoxFit.contain,
  });
  final String? path;
  final double height;
  final String placeholderText;
  final bool whiteBackground;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final exists = Get.find<LocalFileService>().existsSync(path);
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: whiteBackground ? Colors.white : AppColors.background,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
        border: Border.all(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: exists
          ? Image.file(
              File(path!),
              fit: fit,
              errorBuilder: (_, __, ___) => _placeholder('File unreadable'),
            )
          : _placeholder(path != null && path!.isNotEmpty ? 'File unavailable' : placeholderText),
    );
  }

  Widget _placeholder(String text) => Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Iconsax.gallery, color: AppColors.textSecondary),
          const SizedBox(height: AppSizes.xs),
          Text(text, style: const TextStyle(fontSize: AppSizes.fontSizeXs, color: AppColors.textSecondary)),
        ]),
      );
}
