import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';

import 'package:meepl_air_quality_audit/data/services/image_compression_service.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';

/// Common reusable image picker + lossless-quality compressor.
///
/// Lets the user choose between Camera and Gallery, then compresses the
/// selected image via [ImageCompressionService] before saving locally or
/// uploading to the backend.
class ImagePickerHelper {
  ImagePickerHelper._();

  static final ImagePicker _picker = ImagePicker();

  /// Shows a Camera / Gallery picker sheet and returns the raw picked file path.
  /// Returns `null` if the user cancels or an error occurs.
  static Future<String?> pickImagePath(BuildContext context) async {
    final source = await showSourcePickerSheet(context);
    if (source == null) return null;

    try {
      final XFile? picked = await _picker.pickImage(source: source);
      return picked?.path;
    } catch (e) {
      Get.snackbar(
        'Image Error',
        'Could not select the image: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error,
        colorText: Colors.white,
      );
      return null;
    }
  }

  /// Shows a Camera / Gallery picker sheet, compresses the chosen image
  /// without visible quality loss, saves it locally, and returns the file path.
  /// Returns `null` if the user cancels or an error occurs.
  static Future<String?> pickAndCompressImage(
    BuildContext context, {
    String prefix = 'img',
    int maxDimension = 1920,
    int quality = 88,
  }) async {
    final pickedPath = await pickImagePath(context);
    if (pickedPath == null) return null;

    try {
      final compressor = Get.find<ImageCompressionService>();
      return await compressor.compressAndSaveFile(
        pickedPath,
        prefix: prefix,
        maxDimension: maxDimension,
        quality: quality,
      );
    } catch (e) {
      Get.snackbar(
        'Image Error',
        'Could not process the selected image: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error,
        colorText: Colors.white,
      );
      return null;
    }
  }

  /// Picks an image from Camera or Gallery and returns compressed bytes
  /// ready for backend upload.
  static Future<Uint8List?> pickAndCompressBytes(
    BuildContext context, {
    int maxDimension = 1920,
    int quality = 88,
  }) async {
    final source = await showSourcePickerSheet(context);
    if (source == null) return null;

    try {
      final XFile? picked = await _picker.pickImage(source: source);
      if (picked == null) return null;

      final compressor = Get.find<ImageCompressionService>();
      return await compressor.compressFileToBytes(
        picked.path,
        maxDimension: maxDimension,
        quality: quality,
      );
    } catch (e) {
      Get.snackbar(
        'Image Error',
        'Could not process the selected image: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error,
        colorText: Colors.white,
      );
      return null;
    }
  }

  /// Displays a bottom sheet to select between Camera and Gallery.
  static Future<ImageSource?> showSourcePickerSheet(BuildContext context) {
    final palette = AppColors.of(context);
    return showModalBottomSheet<ImageSource>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text('Select Image Source', style: AppTextStyles.h3),
              const SizedBox(height: 12),
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: palette.primaryLight,
                  child: Icon(Iconsax.camera, color: palette.primary),
                ),
                title: const Text('Camera', style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: const Text('Take a new photo'),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                onTap: () => Navigator.of(ctx).pop(ImageSource.camera),
              ),
              const SizedBox(height: 4),
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: palette.primaryLight,
                  child: Icon(Iconsax.gallery, color: palette.primary),
                ),
                title: const Text('Gallery', style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: const Text('Choose an existing photo'),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                onTap: () => Navigator.of(ctx).pop(ImageSource.gallery),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
