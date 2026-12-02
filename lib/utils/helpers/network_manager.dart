import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/controllers/audit_sync_controller.dart';

/// Manages real-time network connectivity app-wide in offline-first mode.
///
/// Tracks [isOnline] reactively without blocking offline form entry, and
/// notifies [AuditSyncController] whenever connectivity returns.
class NetworkManager extends GetxController {
  static NetworkManager get instance => Get.isRegistered<NetworkManager>()
      ? Get.find<NetworkManager>()
      : Get.put<NetworkManager>(NetworkManager(), permanent: true);

  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  final Rx<ConnectivityResult> _connectionStatus = ConnectivityResult.none.obs;
  final RxBool isOnline = true.obs;

  ConnectivityResult get connectionStatus => _connectionStatus.value;

  @override
  void onInit() {
    super.onInit();
    try {
      _connectivitySubscription = _connectivity.onConnectivityChanged.listen(
        (List<ConnectivityResult> results) {
          final result = _pickActiveResult(results);
          _updateConnectionStatus(result);
        },
        onError: (_) {},
      );
    } catch (_) {
      // Ignore platform channel errors in isolated test environments.
    }
  }

  @override
  void onReady() {
    super.onReady();
    _checkInitialConnectivity();
  }

  Future<void> _checkInitialConnectivity() async {
    try {
      final results = await _connectivity.checkConnectivity();
      final result = _pickActiveResult(results);
      _updateConnectionStatus(result);
    } catch (_) {
      // Ignore platform channel errors in isolated test environments.
    }
  }

  ConnectivityResult _pickActiveResult(List<ConnectivityResult> results) {
    return results.firstWhere(
      (r) => r != ConnectivityResult.none,
      orElse: () => ConnectivityResult.none,
    );
  }

  void _updateConnectionStatus(ConnectivityResult result) {
    final wasOnline = isOnline.value;
    final nowOnline = result != ConnectivityResult.none;
    _connectionStatus.value = result;
    isOnline.value = nowOnline;

    if (!wasOnline && nowOnline && Get.isRegistered<AuditSyncController>()) {
      Get.find<AuditSyncController>().syncPending();
    }
  }

  /// Manually checks whether any network interface is currently available.
  Future<bool> isConnected() async {
    try {
      final results = await _connectivity.checkConnectivity();
      final online = results.any((result) => result != ConnectivityResult.none);
      isOnline.value = online;
      return online;
    } on PlatformException catch (_) {
      return false;
    } catch (_) {
      return false;
    }
  }

  @override
  void onClose() {
    _connectivitySubscription?.cancel();
    super.onClose();
  }
}
