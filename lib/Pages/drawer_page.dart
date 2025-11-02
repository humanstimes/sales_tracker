import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_tracker/Widgets/banner_ad.dart';
import 'package:sales_tracker/Widgets/dimension.dart';
import 'package:sales_tracker/Widgets/textWidget.dart';
import 'package:sales_tracker/class/whatsapp_class.dart';

class Drawers extends StatelessWidget {
  Drawers({super.key});

  final WhatsappClass whatsappClass = WhatsappClass();

  final List<String> drawerList = [
    "IGNOU Groups",
    "Help & Support",
    "Visit our YouTube Channel",
    "Follow us on Instagram",
    "Website Downloads",
  ];

  void handleTap(BuildContext context, String item) {
    switch (item) {
      case "IGNOU Groups":
        // Get.to(GroupCollection());
        break;
      case "Help & Support":
        whatsappClass.openWhatsApp(
          phoneNumber: "7531014344",
          message: "Hello, I need help regarding the app.",
        );
        break;
      case "Visit our YouTube Channel":
        whatsappClass.openUrl(link: "https://www.youtube.com/@ignouofficials");
        // TODO: Add YouTube channel link

        break;
      case "Follow us on Instagram":
        // TODO: Add Instagram link
        whatsappClass.openUrl(link: "https://www.instagram.com/ignouofficials");
        break;
      case "Website Downloads":
        // Get.to(WebsiteDownloadsPage());
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(D.h8),
      child: ListView(
        padding: EdgeInsets.all(D.h8),
        children: [
          Image.asset("assets/logo.png", height: D.h100),

          TextWidget(
            text:
                "We are working hard to provide you with the best and free materials. "
                "If you don't find your material, please share it with us — we will upload it soon.",
            fontSize: D.t13,
            fontWeight: FontWeight.bold,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: D.t10),

          // 🔹 Dynamically build list
          ...drawerList.map((item) {
            return Card(
              child: ListTile(
                title: Text(item),
                onTap: () => handleTap(context, item),
              ),
            );
          }).toList(),

          Padding(
            padding: EdgeInsets.all(D.t10),
            child: const BannerAdWidget(),
          ),
        ],
      ),
    );
  }
}
