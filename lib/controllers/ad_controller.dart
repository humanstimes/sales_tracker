import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:sales_tracker/controllers/coin_controller.dart';
import 'package:sales_tracker/helper/ad_helper.dart';

class AdController extends GetxController {
  RewardedAd? rewardedAd;
  final coinController = Get.put(CoinController());

  @override
  void onInit() {
    super.onInit();

    _initializeAds();
  }

  Future<void> _initializeAds() async {
    try {
      await MobileAds.instance.initialize();
      await MobileAds.instance.setAppMuted(true);
      print("✅ Mobile Ads Initialized Successfully");
      loadRewardAd();
    } catch (e, st) {
      print("⚠️ Failed to initialize Mobile Ads: $e\n$st");
    }
  }

  bool get canShowRewardAd => coinController.coins.value <= 0;
  void coinTracker() {
    coinController.coins.listen((value) {
      if (value <= 0) {
        rewardedAd == null ? loadRewardAd() : showRewardAd();
      }
    });
  }

  void loadRewardAd() async {
    try {
      print("📢 Attempting to load Rewarded Ad...");
      await RewardedAd.load(
        adUnitId: getRewardedAdUnitId(),
        request: const AdRequest(),
        rewardedAdLoadCallback: RewardedAdLoadCallback(
          onAdLoaded: (ad) {
            rewardedAd = ad;
            print('✅ Rewarded Ad Loaded Successfully');
          },
          onAdFailedToLoad: (error) {
            print('❌ Failed to load Rewarded Ad: $error');
            rewardedAd = null;
          },
        ),
      );
    } catch (e, st) {
      print('⚠️ Exception while loading Rewarded Ad: $e\n$st');
      rewardedAd = null;
    }
  }

  // ... (existing code above)
  void showRewardAd() {
    try {
      if (rewardedAd == null) {
        print("⚠️ Rewarded Ad not loaded yet. Loading new one...");
        loadRewardAd();
        return;
      }

      rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          print("🧹 Rewarded Ad dismissed.");
          ad.dispose();
          loadRewardAd();
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
          print("❌ Failed to show Rewarded Ad: $error");
          ad.dispose();
          rewardedAd = null;
          loadRewardAd();
        },
      );

      rewardedAd!.setImmersiveMode(true);

      rewardedAd!.show(
        onUserEarnedReward: (ad, reward) {
          coinController.addCoins(5);
          print("🎉 Reward Earned! +5 coins added.");
        },
      );

      rewardedAd = null;
    } catch (e, st) {
      print("⚠️ Exception while showing Rewarded Ad: $e\n$st");
      rewardedAd = null;
      loadRewardAd(); // Try again safely
    }
  }
  // ... (existing code below)

  @override
  void onClose() {
    try {
      rewardedAd?.dispose();
      print("🧹 Rewarded Ad disposed safely.");
    } catch (e) {
      print("⚠️ Error while disposing Rewarded Ad: $e");
    }
    super.onClose();
  }
}
