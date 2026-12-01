import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/routes/route_names.dart';
import 'package:meepl_air_quality_audit/common/widgets/screens/no_internet_screen.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_text.dart';
import 'package:meepl_air_quality_audit/utils/popups/loaders.dart';

/// Manages real-time network connectivity app-wide and presents [NoInternetScreen]
/// when connectivity drops, automatically restoring the previous screen when online.
class NetworkManager extends GetxController {
  static NetworkManager get instance => Get.isRegistered<NetworkManager>()
      ? Get.find<NetworkManager>()
      : Get.put<NetworkManager>(NetworkManager(), permanent: true);

  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  final Rx<ConnectivityResult> _connectionStatus = ConnectivityResult.none.obs;
  bool _isNoInternetVisible = false;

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
      _connectionStatus.value = result;
      if (result == ConnectivityResult.none) {
        await _updateConnectionStatus(result);
      }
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

  Future<void> _updateConnectionStatus(ConnectivityResult result) async {
    _connectionStatus.value = result;

    if (result == ConnectivityResult.none) {
      Future.delayed(const Duration(milliseconds: 300), () async {
        final navigatorState = Get.key.currentState;
        if (navigatorState == null || !navigatorState.mounted) return;

        final connected = await isConnected();
        if (connected) return;

        if (Get.currentRoute != RouteNames.noInternet &&
            !_isNoInternetVisible) {
          _isNoInternetVisible = true;
          try {
            await Get.to(
              () => NoInternetScreen(
                onRetry: () async {
                  final reconnected = await isConnected();
                  if (reconnected) {
                    if (Get.currentRoute == RouteNames.noInternet) {
                      Get.back();
                    }
                    AppLoaders.successSnackBar(
                      title: 'Back Online',
                      message: AppText.backOnline,
                    );
                  } else {
                    AppLoaders.warningSnackBar(
                      title: 'Still Offline',
                      message: AppText.stillOffline,
                    );
                  }
                },
              ),
              routeName: RouteNames.noInternet,
            );
          } finally {
            _isNoInternetVisible = false;
          }
        }
      });
    } else {
      if (Get.currentRoute == RouteNames.noInternet) {
        Get.back();
        AppLoaders.successSnackBar(
          title: 'Back Online',
          message: AppText.backOnline,
        );
      }
    }
  }

  /// Manually checks whether any network interface is currently available.
  Future<bool> isConnected() async {
    try {
      final results = await _connectivity.checkConnectivity();
      return results.any((result) => result != ConnectivityResult.none);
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
