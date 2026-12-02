import 'package:meepl_air_quality_audit/utils/local_storage/storage_utility.dart';

/// Centralized API configuration.
///
/// The base URL can be supplied at build time via `--dart-define=API_BASE_URL=...`
/// or stored in [AppLocalStorage] under [baseUrlStorageKey].
/// When empty, the app runs purely local-first until connected to a backend.
class ApiConfig {
  ApiConfig._();

  static const String envBaseUrl =
      String.fromEnvironment('API_BASE_URL', defaultValue: '');

  static const String baseUrlStorageKey = 'api_base_url';
  static const String authTokenStorageKey = 'auth_token';

  static const Duration connectTimeout = Duration(seconds: 20);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 60);

  static String get baseUrl {
    try {
      final stored =
          AppLocalStorage().readData<String>(baseUrlStorageKey)?.trim() ?? '';
      if (stored.isNotEmpty) return stored;
    } catch (_) {
      // Ignore if GetStorage is not initialized (e.g. isolated unit tests).
    }
    return envBaseUrl.trim();
  }

  static bool get isConfigured => baseUrl.isNotEmpty;

  static Future<void> setBaseUrl(String url) async {
    await AppLocalStorage().saveData<String>(baseUrlStorageKey, url.trim());
  }

  static String? getAuthToken() {
    try {
      final token = AppLocalStorage().readData<String>(authTokenStorageKey);
      if (token != null && token.trim().isNotEmpty) {
        return token.trim();
      }
    } catch (_) {
      // Ignore if GetStorage is not initialized.
    }
    return null;
  }

  static Future<void> setAuthToken(String? token) async {
    if (token == null || token.trim().isEmpty) {
      await AppLocalStorage().removeData(authTokenStorageKey);
    } else {
      await AppLocalStorage().saveData<String>(authTokenStorageKey, token.trim());
    }
  }
}
