import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/data/repositories/audit_repository.dart';
import 'package:meepl_air_quality_audit/utils/helpers/network_manager.dart';

/// Coordinates automatic & manual background synchronization with
/// connectivity changes and app foreground resume lifecycle events.
class AuditSyncController extends GetxController with WidgetsBindingObserver {
  static AuditSyncController get instance => Get.find<AuditSyncController>();

  final AuditRepository _repo = Get.find<AuditRepository>();
  final NetworkManager _network = Get.find<NetworkManager>();

  final isSyncing = false.obs;
  final isOnline = true.obs;
  final pendingCount = 0.obs;
  final lastSyncAt = Rxn<DateTime>();
  final lastSyncError = RxnString();

  Worker? _connectivityWorker;

  @override
  void onInit() {
    super.onInit();
    isOnline.value = _network.isOnline.value;
    _connectivityWorker = ever<bool>(_network.isOnline, (online) {
      isOnline.value = online;
      if (online) {
        syncPending();
      }
    });
    WidgetsBinding.instance.addObserver(this);
    refreshPendingCount();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _onAppResumed();
    }
  }

  Future<void> _onAppResumed() async {
    final connected = await _network.isConnected();
    isOnline.value = connected;
    await refreshPendingCount();
    if (connected) {
      await syncPending();
    }
  }

  Future<void> refreshPendingCount() async {
    try {
      pendingCount.value = await _repo.pendingSyncCount();
    } catch (_) {
      // Ignore if DB is closed during test teardown.
    }
  }

  /// Synchronizes all pending drafts and sections if online.
  Future<void> syncPending() async {
    if (isSyncing.value) return;
    isSyncing.value = true;
    try {
      final summary = await _repo.syncAllPending(isOnline: isOnline.value);
      lastSyncError.value = summary.lastError;
      if (summary.syncedCount > 0) {
        lastSyncAt.value = DateTime.now();
      }
      await refreshPendingCount();
      if (Get.isRegistered<AuditController>()) {
        await Get.find<AuditController>().reload();
      }
    } finally {
      isSyncing.value = false;
    }
  }

  /// Synchronizes a single [auditId] immediately when online.
  Future<void> syncAudit(String auditId) async {
    if (isSyncing.value) return;
    isSyncing.value = true;
    try {
      final summary = await _repo.syncAudit(auditId, isOnline: isOnline.value);
      lastSyncError.value = summary.lastError;
      if (summary.syncedCount > 0) {
        lastSyncAt.value = DateTime.now();
      }
      await refreshPendingCount();
      if (Get.isRegistered<AuditController>()) {
        await Get.find<AuditController>().reload();
      }
    } finally {
      isSyncing.value = false;
    }
  }

  @override
  void onClose() {
    _connectivityWorker?.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }
}
