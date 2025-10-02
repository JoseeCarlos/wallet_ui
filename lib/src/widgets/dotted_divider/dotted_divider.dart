import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

class DottedDivider extends StatelessWidget {
  const DottedDivider({
    this.color = Colors.black,
    this.gradient,
    super.key,
  });

  final Color color;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      strokeWidth: 2,
      color: color,
      gradient: gradient,
      dashPattern: const [4, 6],
      padding: EdgeInsets.zero,
      child: const SizedBox.shrink(),
    );
  }
}
