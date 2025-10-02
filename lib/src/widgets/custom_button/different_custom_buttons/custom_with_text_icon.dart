import 'package:wallet_ui/src/widgets/custom_button/widget.dart';
import 'package:flutter/material.dart';

class CustomButtonWithIconAndText extends CustomButton {
  CustomButtonWithIconAndText({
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
          child: _CustomButtonWithIconAndTextChild(
            icon: icon,
            text: text,
            textStyle: textStyle,
          ),
        );
}

class _CustomButtonWithIconAndTextChild extends StatelessWidget {
  const _CustomButtonWithIconAndTextChild({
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
