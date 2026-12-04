import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

import 'package:meepl_air_quality_audit/data/services/local_file_service.dart';

class ImageCompressionException implements Exception {
  final String message;
  ImageCompressionException(this.message);
  @override
  String toString() => message;
}

class _CompressParams {
  final Uint8List rawBytes;
  final int maxDimension;
  final int quality;

  const _CompressParams({
    required this.rawBytes,
    required this.maxDimension,
    required this.quality,
  });
}

/// Top-level isolate worker so large camera photos never block the UI thread.
Uint8List _compressInIsolate(_CompressParams params) {
  final img.Image? decoded = img.decodeImage(params.rawBytes);
  if (decoded == null) {
    throw ImageCompressionException('Could not decode the selected image.');
  }

  // Normalize EXIF orientation so camera photos stay upright.
  final img.Image oriented = img.bakeOrientation(decoded);

  final int w = oriented.width;
  final int h = oriented.height;
  final bool needsResize = w > params.maxDimension || h > params.maxDimension;

  final img.Image processed = needsResize
      ? img.copyResize(
          oriented,
          width: w >= h ? params.maxDimension : null,
          height: h > w ? params.maxDimension : null,
          interpolation: img.Interpolation.cubic,
        )
      : oriented;

  final Uint8List encoded = Uint8List.fromList(
    img.encodeJpg(processed, quality: params.quality),
  );

  // If no resize was needed and the original is already smaller, keep original bytes.
  if (!needsResize && params.rawBytes.length <= encoded.length) {
    return params.rawBytes;
  }
  return encoded;
}

/// Common reusable image compression service.
/// Compresses images before local storage or backend upload without visible quality loss.
class ImageCompressionService {
  ImageCompressionService(this._files);

  final LocalFileService _files;

  /// Compresses raw image [bytes] in a background isolate.
  ///
  /// Uses [maxDimension] (default 1920px) and high JPEG [quality] (default 88)
  /// to reduce file size significantly while preserving visual clarity.
  Future<Uint8List> compressBytes(
    Uint8List bytes, {
    int maxDimension = 1920,
    int quality = 88,
  }) async {
    if (bytes.isEmpty) {
      throw ImageCompressionException('Image data is empty.');
    }
    return compute(
      _compressInIsolate,
      _CompressParams(
        rawBytes: bytes,
        maxDimension: maxDimension,
        quality: quality,
      ),
    );
  }

  /// Reads [sourcePath], compresses the image, and returns compressed bytes.
  /// Useful right before uploading an image file to a backend API.
  Future<Uint8List> compressFileToBytes(
    String sourcePath, {
    int maxDimension = 1920,
    int quality = 88,
  }) async {
    final file = File(sourcePath);
    if (!await file.exists()) {
      throw ImageCompressionException('Selected image file was not found.');
    }
    final rawBytes = await file.readAsBytes();
    return compressBytes(
      rawBytes,
      maxDimension: maxDimension,
      quality: quality,
    );
  }

  /// Reads [sourcePath], compresses it without visible quality loss, saves it
  /// to the app's local `audit_images` directory, and returns the saved path.
  Future<String> compressAndSaveFile(
    String sourcePath, {
    String prefix = 'img',
    int maxDimension = 1920,
    int quality = 88,
  }) async {
    final compressed = await compressFileToBytes(
      sourcePath,
      maxDimension: maxDimension,
      quality: quality,
    );
    final fileName = '${prefix}_${DateTime.now().microsecondsSinceEpoch}.jpg';
    return _files.saveImageBytes(fileName, compressed);
  }
}
