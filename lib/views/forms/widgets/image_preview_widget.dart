import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
    this.enableFullScreenPreview = true,
  });
  final String? path;
  final double height;
  final String placeholderText;
  final bool whiteBackground;
  final BoxFit fit;
  final bool enableFullScreenPreview;

  static bool _isNetworkUrl(String? path) {
    if (path == null) return false;
    final p = path.trim().toLowerCase();
    return p.startsWith('http://') || p.startsWith('https://');
  }

  @override
  Widget build(BuildContext context) {
    final trimmed = path?.trim();
    final isNetwork = _isNetworkUrl(trimmed);
    final exists = isNetwork || Get.find<LocalFileService>().existsSync(trimmed);
    final preview = Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: whiteBackground ? Colors.white : AppColors.background,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
        border: Border.all(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: exists
          ? Stack(
              fit: StackFit.expand,
              children: [
                if (isNetwork)
                  Image.network(
                    trimmed!,
                    fit: fit,
                    loadingBuilder: (_, child, progress) => progress == null
                        ? child
                        : const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                    errorBuilder: (_, __, ___) => _placeholder('Image unavailable'),
                  )
                else
                  Image.file(
                    File(trimmed!),
                    fit: fit,
                    errorBuilder: (_, __, ___) => _placeholder('File unreadable'),
                  ),
                if (enableFullScreenPreview)
                  Positioned(
                    right: AppSizes.xsSm,
                    bottom: AppSizes.xsSm,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Iconsax.maximize_4,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            )
          : _placeholder(
              trimmed != null && trimmed.isNotEmpty ? 'File unavailable' : placeholderText,
            ),
    );

    if (!exists || !enableFullScreenPreview) return preview;

    return GestureDetector(
      onTap: () => _openFullScreenPreview(context, trimmed!),
      child: preview,
    );
  }

  void _openFullScreenPreview(BuildContext context, String imagePath) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (_) => _FullScreenImageViewer(imagePath: imagePath),
      ),
    );
  }

  Widget _placeholder(String text) => Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Iconsax.gallery, color: AppColors.textSecondary),
          const SizedBox(height: AppSizes.xs),
          Text(
            text,
            style: const TextStyle(
              fontSize: AppSizes.fontSizeXs,
              color: AppColors.textSecondary,
            ),
          ),
        ]),
      );
}

class _FullScreenImageViewer extends StatelessWidget {
  const _FullScreenImageViewer({required this.imagePath});

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          fit: StackFit.expand,
          children: [
            InteractiveViewer(
              minScale: 0.8,
              maxScale: 5.0,
              child: ImagePreviewWidget._isNetworkUrl(imagePath)
                  ? Image.network(
                      imagePath,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.contain,
                      loadingBuilder: (_, child, progress) => progress == null
                          ? child
                          : const Center(
                              child: CircularProgressIndicator(color: Colors.white),
                            ),
                      errorBuilder: (_, __, ___) => const Center(
                        child: Text(
                          'Unable to display image',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ),
                    )
                  : Image.file(
                      File(imagePath),
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const Center(
                        child: Text(
                          'Unable to display image',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ),
                    ),
            ),
            SafeArea(
              child: Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.smMd),
                  child: Material(
                    color: Colors.black54,
                    shape: const CircleBorder(),
                    child: IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      tooltip: 'Close',
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
