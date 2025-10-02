import 'package:wallet_ui/src/widgets/custom_button/style.dart';
import 'package:flutter/material.dart';
import 'package:wallet_ui/src/widgets/custom_button/different_custom_buttons/custom_with_text.dart';
import 'package:wallet_ui/src/widgets/custom_button/different_custom_buttons/custom_with_icon.dart';
import 'package:wallet_ui/src/widgets/custom_button/different_custom_buttons/custom_with_text_icon.dart';

class CustomButton extends CustomStyleButton {
  const CustomButton({
    required super.onPressed,
    required super.child,
    super.horizontalPadding,
    super.verticalPadding,
    super.radius,
    super.width,
    super.height,
    super.backgroundColor,
    super.elevation,
    super.foregroundColor,
    super.shape,
    super.isLoading,
    super.key,
  });

  factory CustomButton.withText({
    required VoidCallback? onPressed,
    required String text,
    double horizontalPadding,
    double verticalPadding,
    double radius,
    double? width,
    double? height,
    Color backgroundColor,
    double elevation,
    TextStyle? textStyle,
    Color foregroundColor,
    OutlinedBorder? shape,
    bool isLoading,
    Key? key,
  }) = CustomButtonWithText;

  const factory CustomButton.withIcon({
    required VoidCallback? onPressed,
    required Widget icon,
    double horizontalPadding,
    double verticalPadding,
    double radius,
    double? width,
    double? height,
    Color backgroundColor,
    double elevation,
    Color foregroundColor,
    OutlinedBorder? shape,
    Key? key,
  }) = CustomButtonWithIcon;

  factory CustomButton.withIconAndText({
    required VoidCallback? onPressed,
    required Widget icon,
    required String text,
    double horizontalPadding,
    double verticalPadding,
    double radius,
    double? width,
    double? height,
    Color backgroundColor,
    double elevation,
    TextStyle? textStyle,
    Color foregroundColor,
    OutlinedBorder? shape,
    Key? key,
  }) = CustomButtonWithIconAndText;
}

class CustomButton2 extends CustomStyleButton2 {
  const CustomButton2({
    required super.onPressed,
    required super.child,
    super.horizontalPadding,
    super.verticalPadding,
    super.radius,
    super.width,
    super.height,
    super.backgroundColor,
    super.elevation,
    super.foregroundColor,
    super.shape,
    super.isLoading,
    super.key,
  });

  factory CustomButton2.withText({
    required VoidCallback? onPressed,
    required String text,
    double horizontalPadding,
    double verticalPadding,
    double radius,
    double? width,
    double? height,
    Color backgroundColor,
    double elevation,
    TextStyle? textStyle,
    Color foregroundColor,
    OutlinedBorder? shape,
    bool isLoading,
    Key? key,
  }) = CustomButtonWithText2;
}
