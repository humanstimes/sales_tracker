import 'package:url_launcher/url_launcher.dart';

class WhatsappClass {
  Future<void> openWhatsApp({
    required String phoneNumber,
    required String message,
  }) async {
    final encodedMessage = Uri.encodeComponent(message);
    final whatsappUrl = Uri.parse(
      "https://api.whatsapp.com/send?phone=91$phoneNumber&text=$encodedMessage",
    );

    if (await canLaunchUrl(whatsappUrl)) {
      await launchUrl(whatsappUrl, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch WhatsApp';
    }
  }

  Future<void> joinGroup({required String grpLink}) async {
    final whatsappUrl = Uri.parse(grpLink);

    if (await canLaunchUrl(whatsappUrl)) {
      await launchUrl(whatsappUrl, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch WhatsApp';
    }
  }

  Future<void> youtube({required String youtubeurl}) async {
    final youtubeurl = Uri.parse("https://www.instagram.com/ignouofficials");

    if (await canLaunchUrl(youtubeurl)) {
      await launchUrl(youtubeurl, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch Youtube';
    }
  }

  Future<void> openUrl({required String link}) async {
    final url = Uri.parse(link);

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch Instagram';
    }
  }
}
