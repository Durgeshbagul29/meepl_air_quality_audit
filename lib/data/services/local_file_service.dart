import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';

/// Safe local file operations (application documents directory).
class LocalFileService {
  Future<Directory> signaturesDir() async {
    final base = await getApplicationDocumentsDirectory();
    final dir = Directory('${base.path}${Platform.pathSeparator}signatures');
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  /// Writes [bytes] to [fileName] inside the signatures directory and returns the path.
  Future<String> saveSignatureBytes(String fileName, Uint8List bytes) async {
    final dir = await signaturesDir();
    final file = File('${dir.path}${Platform.pathSeparator}$fileName');
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }

  Future<Directory> imagesDir() async {
    final base = await getApplicationDocumentsDirectory();
    final dir = Directory('${base.path}${Platform.pathSeparator}audit_images');
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  /// Writes [bytes] to [fileName] inside the audit images directory and returns the path.
  Future<String> saveImageBytes(String fileName, Uint8List bytes) async {
    final dir = await imagesDir();
    final file = File('${dir.path}${Platform.pathSeparator}$fileName');
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }

  bool existsSync(String? path) {
    if (path == null || path.isEmpty) return false;
    try {
      return File(path).existsSync();
    } catch (_) {
      return false;
    }
  }

  Future<void> deleteIfExists(String? path) async {
    if (path == null || path.isEmpty) return;
    try {
      final f = File(path);
      if (await f.exists()) {
        await f.delete();
      }
    } catch (_) {
      // Deleting an old file is best-effort; never crash the UI.
    }
  }
}
