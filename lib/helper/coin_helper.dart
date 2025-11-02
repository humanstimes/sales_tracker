import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_tracker/Pages/no_internet.dart';
import 'package:sales_tracker/controllers/ad_controller.dart';
import 'package:sales_tracker/controllers/coin_controller.dart';
import 'package:sales_tracker/controllers/connectivity_controller.dart';

/// ✅ Universal helper for handling coin or ad-based actions.
/// Can be used for webview navigation, feature unlocks, etc.
class AdCoinHelper {
  static final AdController _adController = Get.put(AdController());
  static final CoinController _coinController = Get.put(CoinController());
  static final ConnectivityController _connectivityController = Get.put(
    ConnectivityController(),
  );

  /// Handles either spending a coin or showing a rewarded ad.
  /// - [url] → optional (if you want to navigate to a webview)
  /// - [onNavigate] → optional (if you want to execute a custom navigation)
  static Future<void> handleAdOrCoin({
    required BuildContext context,
    String? url,
    Function(String url)? onNavigate,
    VoidCallback? onAction, // for cases without URL
  }) async {
    try {
      // ✅ 1️⃣ Check internet before doing anything
      final isConnected = await _connectivityController
          .checkInitialConnection();
      if (!isConnected) {
        Get.offAll(() => NoConnectivy()); // Navigate to no internet page
        return;
      }

      // ✅ If user has coins, spend one and continue
      if (_coinController.coins.value > 0) {
        _coinController.spendCoins(1);

        // ✅ Handle flexible navigation
        if (onNavigate != null && url != null) {
          onNavigate(url);
        } else if (onAction != null) {
          onAction();
        }
        return;
      }

      // ✅ If no coins, try showing a Rewarded Ad
      if (_adController.rewardedAd != null) {
        _adController.showRewardAd();
        return;
      }

      // ❌ If Ad not ready, try reloading
      _adController.loadRewardAd();

      if (onNavigate != null && url != null) {
        onNavigate(url);
      } else if (onAction != null) {
        onAction();
      }

      // 🧠 Optional feedback
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Ad not ready yet. Please try again in a few seconds."),
          duration: Duration(seconds: 2),
        ),
      );
    } catch (e, st) {
      print("⚠️ Error in handleAdOrCoin: $e\n$st");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Something went wrong: $e")));
    }
  }
}
