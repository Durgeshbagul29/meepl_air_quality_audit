import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:signature/signature.dart' as sig;

import 'package:meepl_air_quality_audit/data/services/signature_image_service.dart';

/// Drives one signature-capture dialog:
/// Signature Pad -> raw image bytes -> SignatureImageService -> PNG file -> path.
class SignatureCaptureController extends GetxController {
  final sig.SignatureController pad = sig.SignatureController(
    penStrokeWidth: 3,
    penColor: Colors.black,
    exportBackgroundColor: Colors.white,
  );
  final SignatureImageService _service = Get.find<SignatureImageService>();

  final isSaving = false.obs;
  final error = RxnString();

  void clearPad() {
    pad.clear();
    error.value = null;
  }

  /// Returns the saved PNG file path, or null when saving failed.
  Future<String?> saveSignature(String roleKey) async {
    if (pad.isEmpty) {
      error.value = 'Please draw a signature before saving.';
      return null;
    }
    isSaving.value = true;
    error.value = null;
    try {
      final Uint8List? raw = await pad.toPngBytes();
      if (raw == null || raw.isEmpty) {
        error.value = 'Could not capture the signature.';
        return null;
      }
      return await _service.savePngFromBytes(raw, roleKey);
    } on SignatureException catch (e) {
      error.value = e.message;
      return null;
    } catch (e) {
      error.value = 'Unexpected error while saving signature: $e';
      return null;
    } finally {
      isSaving.value = false;
    }
  }

  @override
  void onClose() {
    pad.dispose();
    super.onClose();
  }
}
