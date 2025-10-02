import 'package:flutter/material.dart';
import 'package:wallet_ui/src/widgets/custom_button/widget.dart';

class CustomButtonWithIcon extends CustomButton {
  const CustomButtonWithIcon({
    required super.onPressed,
    required Widget icon,
    super.horizontalPadding = 0,
    super.verticalPadding,
    super.radius = 16,
    super.width,
    super.height,
    super.backgroundColor,
    super.elevation,
    super.foregroundColor,
    super.shape,
    super.key,
  }) : super(child: icon);
}
