import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class BannerAdWidget extends StatefulWidget {
  const BannerAdWidget({super.key});

  @override
  State<BannerAdWidget> createState() => _BannerAdWidgetState();
}

class _BannerAdWidgetState extends State<BannerAdWidget> {
  BannerAd? _bannerAd;
  bool _isAdLoaded = false;
  late StreamSubscription _connectivitySub;
  bool _isOnline = true;

  @override
  void initState() {
    super.initState();
    _initConnectivityListener();
    _loadAdIfOnline();
  }

  void _initConnectivityListener() {
    _connectivitySub = Connectivity().onConnectivityChanged.listen((status) {
      final online = status != ConnectivityResult.none;
      if (online && !_isAdLoaded) {
        _loadAdIfOnline();
      } else if (!online) {
        setState(() => _isOnline = false);
      }
    });
  }

  Future<void> _loadAdIfOnline() async {
    final connectivity = await Connectivity().checkConnectivity();
    if (connectivity == ConnectivityResult.none) {
      debugPrint("⚠️ No internet — skipping ad load");
      setState(() => _isOnline = false);
      return;
    }

    setState(() => _isOnline = true);

    try {
      await MobileAds.instance.initialize();

      final ad = BannerAd(
        adUnitId: getBannerAdUnitId(),
        request: const AdRequest(),
        size: AdSize.banner,
        listener: BannerAdListener(
          onAdLoaded: (ad) {
            if (mounted) {
              setState(() {
                _bannerAd = ad as BannerAd;
                _isAdLoaded = true;
              });
            }
            debugPrint('✅ Banner Ad Loaded');
          },
          onAdFailedToLoad: (ad, error) {
            ad.dispose();
            debugPrint('❌ Ad Load Failed: $error');
            if (mounted) {
              setState(() {
                _isAdLoaded = false;
                _bannerAd = null;
              });
            }
          },
        ),
      );

      await ad.load();
    } catch (e, st) {
      debugPrint('⚠️ BannerAd load failed: $e\n$st');
    }
  }

  @override
  void dispose() {
    _connectivitySub.cancel();
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isOnline) {
      return const SizedBox(
        height: 50,
        child: Center(child: Text("📴 Offline")),
      );
    }

    if (_isAdLoaded && _bannerAd != null) {
      return Container(
        alignment: Alignment.center,
        width: _bannerAd!.size.width.toDouble(),
        height: _bannerAd!.size.height.toDouble(),
        child: AdWidget(ad: _bannerAd!),
      );
    }

    return const SizedBox(height: 50); // keep layout stable
  }
}

String getBannerAdUnitId() => 'ca-app-pub-3940256099942544/6300978111';
