import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_tracker/Pages/splash_screen.dart';
import 'package:sales_tracker/Widgets/button_widget.dart';
import 'package:sales_tracker/Widgets/dimension.dart';
import 'package:sales_tracker/Widgets/textWidget.dart';
import 'package:sales_tracker/controllers/connectivity_controller.dart';

class NoConnectivy extends StatelessWidget {
  NoConnectivy({super.key});
  final ConnectivityController connectivityController = Get.put(
    ConnectivityController(),
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextWidget(text: "No Internet Connection"),

            Padding(
              padding: EdgeInsets.all(D.h8),
              child: ButtonWidget(
                text: "Try Again",
                onPressedFn: () {
                  Get.offAll(SplashScreen());
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
