import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_tracker/Pages/homePage.dart';
import 'package:sales_tracker/Pages/no_internet.dart';
import 'package:sales_tracker/Widgets/dimension.dart';
import 'package:sales_tracker/controllers/ad_controller.dart';
import 'package:sales_tracker/controllers/coin_controller.dart';
import 'package:sales_tracker/controllers/connectivity_controller.dart';
import 'package:sales_tracker/helper/update_helper.dart';

class SplashScreen extends StatefulWidget {
  SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final CoinController coinController = Get.put(CoinController());
  final ConnectivityController connectivityController = Get.put(
    ConnectivityController(),
  );
  final AdController adController = Get.put(AdController());
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      InAppUpdateHelper.checkForUpdate(context);
    });
    _startApp();
  }

  Future<void> _startApp() async {
    final hasInternet = await connectivityController.checkInitialConnection();

    if (!hasInternet) {
      Get.offAll(() => NoConnectivy());
      return;
    }

    // Now load AdController safely
    // Get.put(AdController(), permanent: true);

    // Then move to main page
    Timer(const Duration(seconds: 5), () {
      Get.offAll(HomePage());
    });

    // Start listening for connectivity changes
    connectivityController.listenForChanges();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: true,
        top: true,
        child: Center(
          child: Column(
            spacing: D.r30,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: D.h300,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/splash.gif"),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              CircularProgressIndicator(color: Colors.green),
            ],
          ),
        ),
      ),
    );
  }
}
