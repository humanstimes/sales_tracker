import 'package:flutter/material.dart';
import 'package:sales_tracker/Widgets/textWidget.dart';

class ButtonWidget extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? textColor;
  final VoidCallback? onPressedFn;
  final BorderRadius? boRadius;
  final VoidCallback? onLongPress;
  final TextOverflow? textOverflow;
  final Color? buttonColor;
  final Color? forGroundColor;

  const ButtonWidget({
    super.key,
    required this.text,
    this.onPressedFn,
    this.textColor,
    this.fontSize,
    this.fontWeight,
    this.boRadius,
    this.onLongPress,
    this.textOverflow,
    this.buttonColor,
    this.forGroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor ?? Colors.white,
        foregroundColor: forGroundColor ?? Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: boRadius ?? BorderRadius.circular(8),
        ),
      ),
      onPressed: onPressedFn,
      onLongPress: onLongPress,
      child: TextWidget(
        overflow: textOverflow ?? TextOverflow.ellipsis,
        text: text,
        fontSize: fontSize ?? 16,
        fontWeight: fontWeight ?? FontWeight.w500,
        color: textColor ?? Colors.black,
      ),
    );
  }
}
