import 'dart:typed_data';

import 'package:image/image.dart' as img;

import 'package:meepl_air_quality_audit/data/services/local_file_service.dart';

class SignatureException implements Exception {
  final String message;
  SignatureException(this.message);
  @override
  String toString() => message;
}

/// Raw signature image bytes -> processed image -> PNG bytes -> local .png file.
/// The returned value is the real file path stored in SignoffModel.
class SignatureImageService {
  SignatureImageService(this._files);
  final LocalFileService _files;

  Future<String> savePngFromBytes(Uint8List rawBytes, String roleKey) async {
    if (rawBytes.isEmpty) {
      throw SignatureException('Signature is empty.');
    }
    final img.Image? decoded = img.decodeImage(rawBytes);
    if (decoded == null) {
      throw SignatureException('Could not read the signature image.');
    }
    if (!_hasInk(decoded)) {
      throw SignatureException('Signature is empty. Please draw a signature.');
    }
    final Uint8List png = Uint8List.fromList(img.encodePng(decoded));
    final name = 'sig_${roleKey}_${DateTime.now().microsecondsSinceEpoch}.png';
    try {
      return await _files.saveSignatureBytes(name, png);
    } catch (e) {
      throw SignatureException('Could not save the signature file: $e');
    }
  }

  /// True when at least one pixel is visibly darker than white.
  bool _hasInk(img.Image image) {
    const step = 2;
    for (var y = 0; y < image.height; y += step) {
      for (var x = 0; x < image.width; x += step) {
        final p = image.getPixel(x, y);
        if (p.a > 0 && (p.r < 200 || p.g < 200 || p.b < 200)) {
          return true;
        }
      }
    }
    return false;
  }
}
