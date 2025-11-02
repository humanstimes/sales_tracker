import 'package:flutter/material.dart';

class TextWidget extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;
  final Alignment alignment;
  final int? maxLines;
  final double? height;
  final TextAlign? textAlign;
  double? wordspacing;
  final TextOverflow? overflow;
  TextWidget({
    this.overflow,
    this.wordspacing,
    this.textAlign = TextAlign.center,
    this.text = '',
    this.fontSize = 16,
    this.fontWeight = FontWeight.normal,
    this.color = Colors.black,
    this.alignment = Alignment.topLeft,
    this.maxLines,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      textAlign: textAlign,
      text,
      style: TextStyle(
        wordSpacing: wordspacing,
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
        overflow: overflow,
      ),
      maxLines: maxLines,
    );
  }
}
