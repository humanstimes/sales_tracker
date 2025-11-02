import 'package:flutter/material.dart';
import 'package:in_app_update/in_app_update.dart';

class InAppUpdateHelper {
  static Future<void> checkForUpdate(BuildContext context) async {
    try {
      final info = await InAppUpdate.checkForUpdate();

      if (info.updateAvailability == UpdateAvailability.updateAvailable) {
        // ✅ Flexible update (user can continue using app while it downloads)
        await InAppUpdate.performImmediateUpdate();
        // OR for flexible style:
        // await InAppUpdate.startFlexibleUpdate();
      } else {
        debugPrint('✅ App is already up to date.');
      }
    } catch (e) {
      debugPrint('⚠️ Failed to check for update: $e');
      // You may show a snackbar or log here.
    }
  }
}
