import 'package:flutter/material.dart';
import 'package:sales_tracker/Widgets/textWidget.dart';

class SnackbarHelper {
  /// Shows a Material snackbar using ScaffoldMessenger.
  /// Requires a valid [BuildContext] that has a Scaffold ancestor.
  static void show({
    required BuildContext context,
    required String title,
    required String message,
    Color backgroundColor = Colors.black87,
    Color textColor = Colors.white,
    Duration duration = const Duration(seconds: 3),
  }) {
    final messenger = ScaffoldMessenger.maybeOf(context);

    if (messenger == null) {
      debugPrint("⚠️ SnackbarHelper: No ScaffoldMessenger found in context.");
      return;
    }

    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: backgroundColor,
        duration: duration,
        content: GestureDetector(
          child: Row(
            children: [
              Expanded(
                child: TextWidget(text: "$title\n$message", color: textColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
