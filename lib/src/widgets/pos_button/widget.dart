import 'package:wallet_ui/wallet_ui.dart';
import 'package:flutter/material.dart';

/// {@template pos_button}
/// A `POS` design for Button
/// {@endtemplate}
class PosButton extends PosStyleButton {
  /// {@macro timbersoft_app_bar}
  const PosButton({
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

  /// Creates a `POS` Button with only text
  factory PosButton.withText({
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
  }) = _PosButtonWithText;

  /// Creates a `POS` Button with only icon
  const factory PosButton.withIcon({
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
  }) = _PosButtonWithIcon;

  /// Creates a `POS` Button with icon and text
  factory PosButton.withIconAndText({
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
  }) = _PosButtonWithIconAndText;
}

class _PosButtonWithText extends PosButton {
  _PosButtonWithText({
    required super.onPressed,
    required String text,
    TextStyle? textStyle,
    super.isLoading,
    super.horizontalPadding,
    super.verticalPadding,
    super.radius,
    super.width,
    super.height,
    super.backgroundColor,
    super.elevation,
    super.foregroundColor,
    super.shape,
    super.key,
  }) : super(
          child: _PosButtonWithTextChild(
            text: text,
            textStyle: textStyle,
            isLoading: isLoading,
          ),
        );
}

class _PosButtonWithTextChild extends StatelessWidget {
  const _PosButtonWithTextChild({
    required this.text,
    required this.isLoading,
    this.textStyle,
  });

  final String text;
  final TextStyle? textStyle;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Stack(
        alignment: Alignment.center,
        children: [
          Text(
            text,
            style: const TextStyle(
              color: Colors.transparent,
            ),
          ),
          SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              color: Colors.grey.shade400,
            ),
          ),
        ],
      );
    }

    return Text(
      text,
      style: textStyle ??
          const TextStyle(
            fontSize: 17,
          ),
    );
  }
}

class _PosButtonWithIcon extends PosButton {
  const _PosButtonWithIcon({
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

class _PosButtonWithIconAndText extends PosButton {
  _PosButtonWithIconAndText({
    required super.onPressed,
    required Widget icon,
    required String text,
    super.horizontalPadding,
    super.verticalPadding = 13,
    super.radius,
    super.width,
    super.height,
    super.backgroundColor,
    super.elevation = 0,
    TextStyle? textStyle = const TextStyle(
      fontSize: 15,
    ),
    super.foregroundColor,
    super.shape,
    super.key,
  }) : super(
          child: _PosButtonWithIconAndTextChild(
            icon: icon,
            text: text,
            textStyle: textStyle,
          ),
        );
}

class _PosButtonWithIconAndTextChild extends StatelessWidget {
  const _PosButtonWithIconAndTextChild({
    required this.icon,
    required this.text,
    this.textStyle,
  });

  final Widget icon;
  final String text;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon,
        const SizedBox(width: 5),
        Flexible(
          child: Text(
            text,
            style: textStyle ??
                const TextStyle(
                  fontSize: 17,
                ),
          ),
        ),
      ],
    );
  }
}
