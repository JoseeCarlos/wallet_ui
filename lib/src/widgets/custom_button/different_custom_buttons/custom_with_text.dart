import 'package:flutter/material.dart';
import 'package:wallet_ui/src/widgets/custom_button/widget.dart';

class CustomButtonWithText extends CustomButton {
  CustomButtonWithText({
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
          child: _CustomButtonWithTextChild(
            text: text,
            textStyle: textStyle,
            isLoading: isLoading,
          ),
        );
}

class _CustomButtonWithTextChild extends StatelessWidget {
  const _CustomButtonWithTextChild({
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

class CustomButtonWithText2 extends CustomButton2 {
  CustomButtonWithText2({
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
          child: _CustomButtonWithTextChild2(
            text: text,
            textStyle: textStyle,
            isLoading: isLoading,
          ),
        );
}

class _CustomButtonWithTextChild2 extends StatelessWidget {
  const _CustomButtonWithTextChild2({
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

    /*return Text(
      text,
      style: textStyle ??
          const TextStyle(
            fontSize: 17,
          ),
    );*/

    return Container(
      width: double.infinity, // Ancho igual al ancho del padre
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.fromARGB(255, 77, 56, 155),
            Color.fromARGB(255, 155, 205, 247),
          ],
        ),
        borderRadius: BorderRadius.circular(10), // Borde redondeado
      ),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
      child: Center(
        child: Text(
          text,
          style: textStyle ??
              const TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
        ),
      ),
    );
  }
}
