import 'package:get/get.dart';
import 'package:sales_tracker/models/setting_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class SettingsController extends GetxController {
  var settings = LeadSettings().obs;

  @override
  void onInit() {
    super.onInit();
    loadSettings();
  }

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString('lead_settings');
    if (jsonStr != null) {
      settings.value = LeadSettings.fromJson(jsonDecode(jsonStr));
    }
  }

  Future<void> saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('lead_settings', jsonEncode(settings.value.toJson()));
  }

  void toggleMandatory(bool value) {
    settings.update((s) {
      s!.isLeadIdMandatory = value;
    });
    saveSettings();
  }

  void setMaxDigits(int value) {
    settings.update((s) {
      s!.maxLeadIdDigits = value;
    });
    saveSettings();
  }
}
