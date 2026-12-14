import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:image/image.dart' as img;

import 'package:meepl_air_quality_audit/data/services/image_compression_service.dart';
import 'package:meepl_air_quality_audit/data/services/local_file_service.dart';

class GeoTagImageResult {
  final String savedPath;
  final String? locationWarning;

  const GeoTagImageResult({
    required this.savedPath,
    this.locationWarning,
  });
}

class GeoTagLocationData {
  final List<String> lines;
  final String? warning;

  const GeoTagLocationData({
    required this.lines,
    this.warning,
  });
}

class _GeoTagCompressParams {
  final Uint8List rawBytes;
  final List<String> lines;
  final int maxDimension;
  final int quality;

  const _GeoTagCompressParams({
    required this.rawBytes,
    required this.lines,
    required this.maxDimension,
    required this.quality,
  });
}

int _estimateTextWidth(String text, int fontHeight) =>
    (text.length * fontHeight * 0.6).round();

void _drawGeoWatermark(img.Image image, List<String> lines) {
  if (lines.isEmpty) return;

  final imgWidth = image.width;
  final font = imgWidth < 600
      ? img.arial14
      : imgWidth < 900
          ? img.arial24
          : img.arial48;

  final int padding = imgWidth < 600
      ? 16
      : imgWidth < 900
          ? 24
          : 40;
  final int bgPadding = imgWidth < 600
      ? 10
      : imgWidth < 900
          ? 14
          : 20;

  final int lineHeight = font.lineHeight;
  final int totalHeight = (lineHeight * lines.length) + (bgPadding * 2);

  int maxWidth = 0;
  for (final l in lines) {
    final w = _estimateTextWidth(l, lineHeight);
    if (w > maxWidth) maxWidth = w;
  }

  int bgWidth = maxWidth + (bgPadding * 2);
  final int maxAllowedWidth = image.width - (padding * 2);
  if (bgWidth > maxAllowedWidth) {
    bgWidth = maxAllowedWidth;
  }
  if (bgWidth < 0) bgWidth = image.width;

  int bgLeft = padding;
  if (bgLeft + bgWidth > image.width) {
    bgLeft = image.width - bgWidth;
  }
  if (bgLeft < 0) bgLeft = 0;

  final int bgTop = (image.height - totalHeight - padding).clamp(0, image.height);
  final int bgRight = (bgLeft + bgWidth).clamp(0, image.width);
  final int bgBottom = (image.height - padding).clamp(0, image.height);
  final int radius = imgWidth < 600
      ? 14
      : imgWidth < 900
          ? 20
          : 28;
  final int textX = bgLeft + bgPadding;

  img.fillRect(
    image,
    x1: bgLeft,
    y1: bgTop,
    x2: bgRight,
    y2: bgBottom,
    radius: radius,
    color: img.ColorRgba8(0, 0, 0, 160),
  );

  final white = img.ColorRgba8(255, 255, 255, 255);
  final black = img.ColorRgba8(0, 0, 0, 255);
  int currentY = bgTop + bgPadding;

  for (final text in lines) {
    for (int dx = -2; dx <= 2; dx++) {
      for (int dy = -2; dy <= 2; dy++) {
        if (dx != 0 || dy != 0) {
          img.drawString(
            image,
            text,
            font: font,
            x: textX + dx,
            y: currentY + dy,
            color: black,
          );
        }
      }
    }
    img.drawString(
      image,
      text,
      font: font,
      x: textX,
      y: currentY,
      color: white,
    );
    currentY += lineHeight;
  }
}

/// Top-level isolate worker that bakes EXIF orientation, resizes if needed,
/// draws the geo-tag & date-time watermark, and compresses without visible quality loss.
Uint8List _geoTagAndCompressInIsolate(_GeoTagCompressParams params) {
  final img.Image? decoded = img.decodeImage(params.rawBytes);
  if (decoded == null) {
    throw ImageCompressionException('Could not decode the selected image.');
  }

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

  _drawGeoWatermark(processed, params.lines);

  return Uint8List.fromList(
    img.encodeJpg(processed, quality: params.quality),
  );
}

/// Reusable service that stamps images with current GPS location, address,
/// and date/time, then compresses them in a background isolate without
/// visible quality loss before saving locally or uploading.
class ImageGeoTagService {
  ImageGeoTagService(this._files);

  final LocalFileService _files;

  /// Ensures device location services are ON and location permission is granted
  /// before capturing a geo-tagged photo. Prompts the user to enable GPS or
  /// grant permission if disabled/denied. Returns `true` when ready.
  Future<bool> ensureLocationReady(BuildContext context) async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      if (!context.mounted) return false;
      final openSettings = await _showLocationPrompt(
        context,
        title: 'Location is Off',
        message:
            'Please turn on Location (GPS) so the photo can be geo-tagged with accurate latitude and longitude.',
        confirmLabel: 'Turn On Location',
      );
      if (openSettings) {
        await Geolocator.openLocationSettings();
        serviceEnabled = await Geolocator.isLocationServiceEnabled();
      }
      if (!serviceEnabled) {
        return false;
      }
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      Get.snackbar(
        'Location Permission Required',
        'Please allow location permission to geo-tag photos with latitude and longitude.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }

    if (permission == LocationPermission.deniedForever) {
      if (!context.mounted) return false;
      final openSettings = await _showLocationPrompt(
        context,
        title: 'Location Permission Blocked',
        message:
            'Location permission is permanently denied. Please enable it in App Settings to geo-tag photos.',
        confirmLabel: 'Open Settings',
      );
      if (openSettings) {
        await Geolocator.openAppSettings();
        permission = await Geolocator.checkPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return false;
      }
    }

    return true;
  }

  Future<bool> _showLocationPrompt(
    BuildContext context, {
    required String title,
    required String message,
    required String confirmLabel,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(confirmLabel),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  /// Fetches current location coordinates, best-effort address, and
  /// formatted date/time lines for watermarking.
  Future<GeoTagLocationData> fetchGeoTagLines() async {
    final locationData = await _getLocationSafe();
    return GeoTagLocationData(
      lines: <String>[
        ...locationData.lines,
        formatDateTimeText(),
      ],
      warning: locationData.warning,
    );
  }

  /// Stamps [rawBytes] with [lines] and compresses in a background isolate.
  Future<Uint8List> geoTagAndCompressBytes(
    Uint8List rawBytes, {
    required List<String> lines,
    int maxDimension = 1920,
    int quality = 88,
  }) async {
    if (rawBytes.isEmpty) {
      throw ImageCompressionException('Image data is empty.');
    }
    return compute(
      _geoTagAndCompressInIsolate,
      _GeoTagCompressParams(
        rawBytes: rawBytes,
        lines: lines,
        maxDimension: maxDimension,
        quality: quality,
      ),
    );
  }

  /// Captures current GPS location + date/time, draws a geo-tag watermark
  /// and compresses [sourcePath] in a background isolate without visible
  /// quality loss, then saves it to `audit_images`.
  Future<GeoTagImageResult> geoTagCompressAndSaveFile(
    String sourcePath, {
    String prefix = 'img',
    int maxDimension = 1920,
    int quality = 88,
  }) async {
    final file = File(sourcePath);
    if (!await file.exists()) {
      throw ImageCompressionException('Selected image file was not found.');
    }

    // Read file bytes and fetch current location concurrently so neither blocks the other.
    final rawBytesFuture = file.readAsBytes();
    final geoTagFuture = fetchGeoTagLines();

    final rawBytes = await rawBytesFuture;
    if (rawBytes.isEmpty) {
      throw ImageCompressionException('Image data is empty.');
    }

    final geoTag = await geoTagFuture;
    final compressed = await geoTagAndCompressBytes(
      rawBytes,
      lines: geoTag.lines,
      maxDimension: maxDimension,
      quality: quality,
    );

    final fileName = '${prefix}_${DateTime.now().microsecondsSinceEpoch}.jpg';
    final savedPath = await _files.saveImageBytes(fileName, compressed);

    return GeoTagImageResult(
      savedPath: savedPath,
      locationWarning: geoTag.warning,
    );
  }

  Future<GeoTagLocationData> _getLocationSafe() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()
          .timeout(const Duration(seconds: 5))) {
        return const GeoTagLocationData(
          lines: <String>['Location: Off'],
          warning:
              'Location services are turned off. Please enable location services to geo-tag photos accurately.',
        );
      }

      LocationPermission permission =
          await Geolocator.checkPermission().timeout(const Duration(seconds: 5));
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission()
            .timeout(const Duration(seconds: 10));
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return const GeoTagLocationData(
          lines: <String>['Location: Denied'],
          warning:
              'Location permission was denied. Please grant location permission to geo-tag photos accurately.',
        );
      }

      Position? pos;
      try {
        pos = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.high,
            timeLimit: Duration(seconds: 12),
          ),
        );
      } catch (_) {
        try {
          pos = await Geolocator.getCurrentPosition(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.medium,
              timeLimit: Duration(seconds: 6),
            ),
          );
        } catch (_) {
          pos = await Geolocator.getLastKnownPosition();
        }
      }

      if (pos == null) {
        return const GeoTagLocationData(
          lines: <String>['Location: Unavailable'],
          warning: 'Unable to determine current GPS location.',
        );
      }

      final latLng =
          'Lat: ${pos.latitude.toStringAsFixed(6)}, Long: ${pos.longitude.toStringAsFixed(6)}';

      String? address;
      try {
        final placemarks = await placemarkFromCoordinates(
          pos.latitude,
          pos.longitude,
        ).timeout(const Duration(seconds: 5));

        if (placemarks.isNotEmpty) {
          final p = placemarks.first;
          final parts = <String>[
            if (p.subLocality != null && p.subLocality!.isNotEmpty)
              p.subLocality!,
            if (p.locality != null && p.locality!.isNotEmpty) p.locality!,
            if (p.administrativeArea != null &&
                p.administrativeArea!.isNotEmpty)
              p.administrativeArea!,
          ];
          if (parts.isNotEmpty) {
            address = parts.join(', ');
          }
        }
      } catch (_) {
        // Reverse geocoding is best-effort; lat/lng is still included.
      }

      return GeoTagLocationData(
        lines: <String>[
          latLng,
          if (address != null) address,
        ],
      );
    } catch (_) {
      return const GeoTagLocationData(
        lines: <String>['Location: Unavailable'],
        warning: 'Unable to determine current GPS location.',
      );
    }
  }

  /// Formats current local date and time as `dd-MM-yyyy  hh:mm AM/PM`.
  static String formatDateTimeText([DateTime? dateTime]) {
    final d = dateTime ?? DateTime.now();
    final day = d.day.toString().padLeft(2, '0');
    final month = d.month.toString().padLeft(2, '0');
    final year = d.year.toString();

    final hour = d.hour % 12 == 0 ? 12 : d.hour % 12;
    final minute = d.minute.toString().padLeft(2, '0');
    final period = d.hour >= 12 ? 'PM' : 'AM';

    return '$day-$month-$year  ${hour.toString().padLeft(2, '0')}:$minute $period';
  }
}
