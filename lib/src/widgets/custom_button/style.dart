import 'package:flutter/material.dart';

class CustomStyleButton extends StatelessWidget {
  const CustomStyleButton({
    required this.onPressed,
    required this.child,
    this.horizontalPadding = 0,
    this.verticalPadding = 10,
    this.radius = 8,
    this.width = double.infinity,
    this.height,
    this.backgroundColor,
    this.elevation,
    this.foregroundColor,
    this.shape,
    this.isLoading = false,
    super.key,
  });

  /// The callback to be invoked when the button is clicked
  final VoidCallback? onPressed;

  /// The text that represents the button's action
  final Widget child;

  /// Raw value assigned to the horizontal padding
  final double horizontalPadding;

  /// Raw value assigned to the vertical padding
  final double verticalPadding;

  /// Raw value assigned to the border radius
  final double radius;

  /// Width assigned to the Button
  final double? width;

  /// Height assigned to the Button
  final double? height;

  /// Button's Background color
  final Color? backgroundColor;

  /// Defines the button's elevation
  final double? elevation;

  /// Button's Foreground color
  final Color? foregroundColor;

  /// Button's shape
  final OutlinedBorder? shape;

  /// The Loading state of the button
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          elevation: elevation,
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          disabledBackgroundColor: Colors.grey,
          disabledForegroundColor: Colors.grey.shade300,
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: verticalPadding,
          ),
          shape: shape ??
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  radius,
                ),
              ),
        ),
        child: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  color: Colors.white,
                ),
              )
            : child,
      ),
    );
  }
}

class CustomStyleButton2 extends StatelessWidget {
  const CustomStyleButton2({
    required this.onPressed,
    required this.child,
    this.horizontalPadding = 0,
    this.verticalPadding = 10,
    this.radius = 8,
    this.width = double.infinity,
    this.height,
    this.backgroundColor,
    this.elevation,
    this.foregroundColor,
    this.shape,
    this.isLoading = false,
    super.key,
  });

  /// The callback to be invoked when the button is clicked
  final VoidCallback? onPressed;

  /// The text that represents the button's action
  final Widget child;

  /// Raw value assigned to the horizontal padding
  final double horizontalPadding;

  /// Raw value assigned to the vertical padding
  final double verticalPadding;

  /// Raw value assigned to the border radius
  final double radius;

  /// Width assigned to the Button
  final double? width;

  /// Height assigned to the Button
  final double? height;

  /// Button's Background color
  final Color? backgroundColor;

  /// Defines the button's elevation
  final double? elevation;

  /// Button's Foreground color
  final Color? foregroundColor;

  /// Button's shape
  final OutlinedBorder? shape;

  /// The Loading state of the button
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: isLoading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                color: Colors.white,
              ),
            )
          : child,
    );
  }
}
