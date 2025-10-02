import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  const Button({
    Key? key,
    this.onPressed,
    this.colorBorderButton,
    this.icon,
    this.textButton,
    this.height = 65,
    this.width,
    this.colorButton,
    this.colorTextButton,
    this.isLoading = false,
  }) : super(key: key);

  final void Function()? onPressed;
  final String? textButton;
  final Color? colorButton;
  final Color? colorTextButton;
  final Color? colorBorderButton;
  final double height;
  final double? width;
  final Icon? icon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    double widthContext = MediaQuery.of(context).size.width;
    /* if (isLoading) {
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
    }*/
    Widget _child() {
      if (!isLoading) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            icon ?? const SizedBox(),
            (textButton != null && icon != null)
                ? SizedBox(
                    width: 5,
                  )
                : SizedBox(),
            textButton != null
                ? Text(
                    textButton!,
                    style: TextStyle(fontSize: 17, color: colorTextButton),
                    textAlign: TextAlign.center,
                  )
                : const SizedBox(
                    width: 0,
                  )
          ],
        );
      } else if (isLoading) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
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
      return SizedBox();
    }

    return SizedBox(
      width: width,
      child: ElevatedButton(
        onPressed: () {
          if (!isLoading) return onPressed!();
        },
        child: SizedBox(
          height: height,
          child: Center(
              widthFactor: width ?? widthContext,
              heightFactor: 2.4,
              child: _child()),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor:
              isLoading ? Color.fromARGB(255, 105, 105, 105) : colorButton,
          side: colorBorderButton != null
              ? BorderSide(color: colorBorderButton!)
              : null,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
