import 'package:flutter/material.dart';
import 'package:glass_kit/glass_kit.dart';

class GlassBox extends StatelessWidget {
  const GlassBox({
    required this.height,
    required this.width,
    required this.child,
    this.radius = 30,
    this.padding,
    super.key,
  });

  final double height;
  final double width;
  final Widget child;
  final double radius;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      width: width,
      height: height,
      gradient: LinearGradient(
        colors: [
          Colors.grey[200]!.withOpacity(0.50),
          Colors.grey[200]!.withOpacity(0.20),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderGradient: LinearGradient(
        colors: [
          Colors.white.withOpacity(0),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        stops: const [0.0],
      ),
      blur: 10,
      borderWidth: 1.5,
      elevation: 3,
      shadowColor: Colors.black.withOpacity(0.20),
      borderRadius: BorderRadius.circular(radius),
      padding: padding,
      child: child,
    );
  }
}
