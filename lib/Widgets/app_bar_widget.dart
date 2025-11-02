import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_tracker/Widgets/button_widget.dart';
import 'package:sales_tracker/Widgets/dimension.dart';
import 'package:sales_tracker/Widgets/textWidget.dart';
import 'package:sales_tracker/controllers/ad_controller.dart';
import 'package:sales_tracker/controllers/coin_controller.dart';

class AppBarWidget extends StatelessWidget {
  final CoinController coinController = Get.put(CoinController());
  final String title;
  String searchQuery;
  AppBarWidget({super.key, required this.title, required this.searchQuery});
  final AdController adController = Get.put(AdController());
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => AppBar(
        title: TextWidget(
          text: title,
          fontSize: D.t20,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ButtonWidget(
              textColor: Colors.black,
              text: "${coinController.coins.value} 🪙 Coins",
              onPressedFn: () {
                showCoinDialog();
              },
              fontWeight: FontWeight.bold,
              fontSize: D.t16,
            ),
          ),
        ],

        bottom: PreferredSize(
          preferredSize: Size.fromHeight(D.h8),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 1),
            child: Row(
              children: [
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search by name or lead ID',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(D.h8),
                    ),
                    contentPadding: EdgeInsets.zero,
                  ),
                  onChanged: (value) {
                    searchQuery = value.trim();
                  },
                ),
                // ButtonWidget(text: "Add", onPressedFn: () {}),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showCoinDialog() {
    Get.defaultDialog(
      title: "Your Coins",
      content: Obx(
        () => TextWidget(
          text: "You have 🪙 ${coinController.coins.value} coins.",
          fontSize: D.t16,
        ),
      ),
      confirm: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          ButtonWidget(
            textColor: Colors.black,
            text: "OK",
            onPressedFn: () {
              Get.back();
            },
          ),
          ButtonWidget(
            textColor: Colors.black,
            text: "Add Coins",
            onPressedFn: () {
              adController.showRewardAd();
            },
          ),
        ],
      ),
    );
  }
}
