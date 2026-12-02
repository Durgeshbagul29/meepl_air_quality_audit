import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'package:meepl_air_quality_audit/data/services/api/api_config.dart';

/// Centralized API error representation.
class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final bool isNetworkError;
  final bool isConflict;
  final bool isNotConfigured;
  final Map<String, dynamic>? responseBody;

  const ApiException({
    required this.message,
    this.statusCode,
    this.isNetworkError = false,
    this.isConflict = false,
    this.isNotConfigured = false,
    this.responseBody,
  });

  @override
  String toString() =>
      'ApiException(statusCode: $statusCode, message: $message)';
}

/// Reusable singleton Dio client for all backend communication.
class ApiClient {
  ApiClient._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConfig.baseUrl,
        connectTimeout: ApiConfig.connectTimeout,
        receiveTimeout: ApiConfig.receiveTimeout,
        sendTimeout: ApiConfig.sendTimeout,
        headers: const <String, dynamic>{
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // Always pick up the latest configured baseUrl and auth token.
          final currentBaseUrl = ApiConfig.baseUrl;
          if (currentBaseUrl.isNotEmpty) {
            options.baseUrl = currentBaseUrl;
          }
          final token = ApiConfig.getAuthToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          options.extra['startedAt'] = DateTime.now().millisecondsSinceEpoch;
          if (kDebugMode) {
            debugPrint('[API ->] ${options.method} ${options.path}');
          }
          handler.next(options);
        },
        onResponse: (response, handler) {
          if (kDebugMode) {
            final startedAt = response.requestOptions.extra['startedAt'] as int?;
            final elapsed = startedAt == null
                ? ''
                : ' (${DateTime.now().millisecondsSinceEpoch - startedAt}ms)';
            debugPrint(
              '[API <-] ${response.statusCode} ${response.requestOptions.method} ${response.requestOptions.path}$elapsed',
            );
          }
          handler.next(response);
        },
        onError: (error, handler) {
          if (kDebugMode) {
            debugPrint(
              '[API !!] ${error.response?.statusCode ?? error.type.name} ${error.requestOptions.method} ${error.requestOptions.path}',
            );
          }
          handler.next(error);
        },
      ),
    );
  }

  static final ApiClient instance = ApiClient._internal();

  late final Dio _dio;

  Dio get dio => _dio;

  /// Maps a [DioException] into a safe, user-friendly [ApiException].
  static ApiException mapDioError(DioException error) {
    final statusCode = error.response?.statusCode;
    final rawData = error.response?.data;
    final body = rawData is Map<String, dynamic> ? rawData : null;

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return ApiException(
          message: 'Request timed out. Your changes are safely saved locally.',
          statusCode: statusCode,
          isNetworkError: true,
          responseBody: body,
        );
      case DioExceptionType.connectionError:
        return ApiException(
          message:
              'Unable to reach the server. Changes are safely saved locally.',
          statusCode: statusCode,
          isNetworkError: true,
          responseBody: body,
        );
      case DioExceptionType.cancel:
        return const ApiException(
          message: 'Request was cancelled.',
          isNetworkError: false,
        );
      case DioExceptionType.badResponse:
        final serverMessage = body?['message']?.toString() ??
            body?['error']?.toString() ??
            'Server returned status $statusCode.';
        return ApiException(
          message: serverMessage,
          statusCode: statusCode,
          isNetworkError: false,
          isConflict: statusCode == 409,
          responseBody: body,
        );
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        return ApiException(
          message: 'Network error occurred. Changes remain saved locally.',
          statusCode: statusCode,
          isNetworkError: true,
          responseBody: body,
        );
    }
  }
}
