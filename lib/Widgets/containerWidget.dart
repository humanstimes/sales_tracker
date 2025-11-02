import 'package:flutter/material.dart';
import 'package:sales_tracker/Widgets/dimension.dart';

class ConWidget extends StatelessWidget {
  final double height, width;
  final Color color;
  final Widget child;
  double? borderRadius = D.r30;

  ConWidget({
    required this.child,
    required this.height,
    required this.width,
    required this.color,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(borderRadius!),
      ),
      child: child,
    );
  }
}
