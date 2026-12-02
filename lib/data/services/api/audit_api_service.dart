import 'dart:io';

import 'package:dio/dio.dart';

import 'package:meepl_air_quality_audit/data/services/api/api_client.dart';
import 'package:meepl_air_quality_audit/data/services/api/api_config.dart';

/// Response metadata returned by backend sync endpoints.
class SyncApiResponse {
  final String? serverId;
  final int? serverVersion;
  final DateTime? serverUpdatedAt;
  final String? remoteUrl;
  final Map<String, dynamic> raw;

  const SyncApiResponse({
    this.serverId,
    this.serverVersion,
    this.serverUpdatedAt,
    this.remoteUrl,
    this.raw = const <String, dynamic>{},
  });

  factory SyncApiResponse.fromDynamic(dynamic data) {
    if (data is Map<String, dynamic>) {
      final updatedStr = data['updatedAt'] ?? data['updated_at'];
      return SyncApiResponse(
        serverId: (data['id'] ?? data['auditId'] ?? data['audit_id'])?.toString(),
        serverVersion: data['version'] is int
            ? data['version'] as int
            : int.tryParse('${data['version'] ?? ''}'),
        serverUpdatedAt: updatedStr is String ? DateTime.tryParse(updatedStr) : null,
        remoteUrl: (data['url'] ?? data['fileUrl'] ?? data['file_url'])?.toString(),
        raw: data,
      );
    }
    return const SyncApiResponse();
  }
}

/// Clearly separated Audit API contract using the shared Dio [ApiClient].
///
/// Endpoints follow the REST contract:
/// - `POST /audits`
/// - `PUT /audits/{audit_id}/sections/{section_key}`
/// - `GET /audits/{audit_id}`
/// - `GET /audits?status=draft`
/// - `POST /audits/{audit_id}/sections/{section_key}/files`
/// - `POST /audits/{audit_id}/submit`
class AuditApiService {
  AuditApiService({Dio? dio, bool Function()? isConfiguredOverride})
      : _dioOverride = dio,
        _isConfiguredOverride = isConfiguredOverride;

  final Dio? _dioOverride;
  final bool Function()? _isConfiguredOverride;

  Dio get _dio => _dioOverride ?? ApiClient.instance.dio;

  bool get isConfigured =>
      _isConfiguredOverride?.call() ?? ApiConfig.isConfigured;

  void _ensureConfigured() {
    if (!isConfigured) {
      throw const ApiException(
        message: 'Backend API base URL is not configured. Saved locally.',
        isNotConfigured: true,
        isNetworkError: false,
      );
    }
  }

  /// Creates or ensures a draft audit exists on the backend (idempotent).
  Future<SyncApiResponse> createDraft({
    required String auditId,
    required String idempotencyKey,
    required Map<String, dynamic> metadata,
  }) async {
    _ensureConfigured();
    try {
      final response = await _dio.post<dynamic>(
        '/audits',
        data: <String, dynamic>{
          'auditId': auditId,
          ...metadata,
        },
        options: Options(headers: <String, dynamic>{
          'Idempotency-Key': idempotencyKey,
        }),
      );
      return SyncApiResponse.fromDynamic(response.data);
    } on DioException catch (e) {
      throw ApiClient.mapDioError(e);
    }
  }

  /// Upserts a single section (`SA`–`SJ`) for an audit.
  Future<SyncApiResponse> upsertSection({
    required String auditId,
    required String sectionKey,
    required Map<String, dynamic> sectionData,
    required int localVersion,
    required String idempotencyKey,
    DateTime? lastSyncedAt,
  }) async {
    _ensureConfigured();
    try {
      final response = await _dio.put<dynamic>(
        '/audits/$auditId/sections/$sectionKey',
        data: <String, dynamic>{
          'sectionKey': sectionKey,
          'data': sectionData,
          'localVersion': localVersion,
          if (lastSyncedAt != null)
            'lastSyncedAt': lastSyncedAt.toIso8601String(),
        },
        options: Options(headers: <String, dynamic>{
          'Idempotency-Key': idempotencyKey,
        }),
      );
      return SyncApiResponse.fromDynamic(response.data);
    } on DioException catch (e) {
      throw ApiClient.mapDioError(e);
    }
  }

  /// Retrieves a single audit from the backend.
  Future<Map<String, dynamic>> fetchAudit(String auditId) async {
    _ensureConfigured();
    try {
      final response = await _dio.get<dynamic>('/audits/$auditId');
      if (response.data is Map<String, dynamic>) {
        return response.data as Map<String, dynamic>;
      }
      return const <String, dynamic>{};
    } on DioException catch (e) {
      throw ApiClient.mapDioError(e);
    }
  }

  /// Retrieves draft audits from the backend.
  Future<List<Map<String, dynamic>>> fetchDrafts() async {
    _ensureConfigured();
    try {
      final response = await _dio.get<dynamic>(
        '/audits',
        queryParameters: const <String, dynamic>{'status': 'draft'},
      );
      if (response.data is List) {
        return (response.data as List)
            .whereType<Map<String, dynamic>>()
            .toList();
      }
      if (response.data is Map<String, dynamic>) {
        final items = (response.data as Map<String, dynamic>)['items'];
        if (items is List) {
          return items.whereType<Map<String, dynamic>>().toList();
        }
      }
      return const <Map<String, dynamic>>[];
    } on DioException catch (e) {
      throw ApiClient.mapDioError(e);
    }
  }

  /// Uploads a signature PNG or supporting document via multipart/form-data.
  Future<SyncApiResponse> uploadFile({
    required String auditId,
    required String sectionKey,
    required String roleOrKey,
    required String filePath,
    required String idempotencyKey,
  }) async {
    _ensureConfigured();
    final file = File(filePath);
    if (!await file.exists()) {
      throw ApiException(
        message: 'Local file missing for upload: $roleOrKey',
        isNetworkError: false,
      );
    }

    try {
      final fileName = file.uri.pathSegments.isNotEmpty
          ? file.uri.pathSegments.last
          : '$roleOrKey.png';
      final formData = FormData.fromMap(<String, dynamic>{
        'sectionKey': sectionKey,
        'fieldKey': roleOrKey,
        'file': await MultipartFile.fromFile(file.path, filename: fileName),
      });

      final response = await _dio.post<dynamic>(
        '/audits/$auditId/sections/$sectionKey/files',
        data: formData,
        options: Options(
          contentType: 'multipart/form-data',
          headers: <String, dynamic>{
            'Idempotency-Key': idempotencyKey,
          },
        ),
      );
      return SyncApiResponse.fromDynamic(response.data);
    } on DioException catch (e) {
      throw ApiClient.mapDioError(e);
    }
  }

  /// Final submission of a completed audit.
  Future<SyncApiResponse> submitAudit({
    required String auditId,
    required String idempotencyKey,
    required Map<String, dynamic> payload,
  }) async {
    _ensureConfigured();
    try {
      final response = await _dio.post<dynamic>(
        '/audits/$auditId/submit',
        data: payload,
        options: Options(headers: <String, dynamic>{
          'Idempotency-Key': idempotencyKey,
        }),
      );
      return SyncApiResponse.fromDynamic(response.data);
    } on DioException catch (e) {
      throw ApiClient.mapDioError(e);
    }
  }
}
