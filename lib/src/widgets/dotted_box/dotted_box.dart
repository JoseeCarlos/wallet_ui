import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

class DottedBox extends StatelessWidget {
  const DottedBox({
    required this.radius,
    required this.child,
    this.width = double.infinity,
    this.color,
    super.key,
  });

  final double width;
  final double radius;
  final Widget child;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: DottedBorder(
        radius: Radius.circular(radius),
        borderType: BorderType.RRect,
        strokeWidth: 2,
        color: color ?? Colors.grey.shade400,
        dashPattern: const [4, 6],
        padding: const EdgeInsets.all(15),
        child: child,
      ),
    );
  }
}
