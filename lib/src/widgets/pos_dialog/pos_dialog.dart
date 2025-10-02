import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:wallet_ui/wallet_ui.dart';

class PosDialog extends StatelessWidget {
  const PosDialog({
    required this.icon,
    required this.onOkay,
    this.iconColor = kBlue,
    this.title = '¿Estás seguro?',
    this.text = '',
    this.okayText = 'continuar',
    this.okayColor = Colors.grey,
    this.onCancel,
    this.cancelText = 'cancelar',
    this.cancelColor = kBlue,
    this.reversed = false,
    this.justOneButton = false,
    this.backgroundColor = kBlue,
    this.body,
    super.key,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String text;
  final VoidCallback onOkay;
  final String okayText;
  final Color okayColor;
  final VoidCallback? onCancel;
  final String cancelText;
  final Color cancelColor;
  final bool justOneButton;
  final Color backgroundColor;

  /// By default the Okay button is on the left side
  /// setting this to true the Okay button will be on
  /// the right side
  final bool reversed;
  final Widget? body;

  @override
  Widget build(BuildContext context) {
    final buttons = [
      if (!justOneButton) ...[
        _TextButton(
          onTap: () {
            onCancel?.call();
            Navigator.pop(context);
          },
          text: cancelText.toUpperCase(),
          color: cancelColor,
        ),
      ],
      _TextButton(
        onTap: onOkay,
        text: okayText.toUpperCase(),
        color: okayColor,
      ),
    ];

    return Dialog(
      clipBehavior: Clip.hardEdge,
      backgroundColor: Colors.white,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: kIsWeb ? 400 : null,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: context.height(.07),
                  color: backgroundColor,
                ),
                SizedBox(height: context.height(.045)),
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                  ),
                  child: Text(
                    text,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                    ),
                  ),
                ),
                body ?? const SizedBox.shrink(),
                const SizedBox(height: 20),
                Divider(
                  height: 1,
                  indent: 10,
                  endIndent: 10,
                  color: Colors.grey.shade300,
                ),
                SizedBox(
                  height: 50,
                  child: Row(
                    children: reversed ? buttons.reversed.toList() : buttons,
                  ),
                ),
                const SizedBox(height: 3),
              ],
            ),
          ),
          Positioned(
            top: context.height(.035),
            child: Container(
              width: context.height(.07),
              height: context.height(.07),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 16,
                    color: Colors.black26,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                icon,
                color: iconColor,
                size: 35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TextButton extends StatelessWidget {
  const _TextButton({
    required this.onTap,
    required this.text,
    required this.color,
  });

  final VoidCallback onTap;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}
