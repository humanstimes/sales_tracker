import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_tracker/helper/snack_bar.dart';

class ConnectivityController extends GetxController {
  BuildContext? appContext;
  final Connectivity _connectivity = Connectivity();

  /// Call this to start listening to internet changes in real-time.
  void listenForChanges() {
    _connectivity.onConnectivityChanged.listen((
      List<ConnectivityResult> results,
    ) {
      if (results.contains(ConnectivityResult.none)) {
        SnackbarHelper.show(
          context: appContext!,
          title: "No Internet",
          message: "Please Check Your Internet Connection",
        );
      } else {}
    });
  }

  /// Call this once (like in SplashScreen) to check current status.
  Future<bool> checkInitialConnection() async {
    final results = await _connectivity.checkConnectivity();
    return !results.contains(ConnectivityResult.none);
  }
}
