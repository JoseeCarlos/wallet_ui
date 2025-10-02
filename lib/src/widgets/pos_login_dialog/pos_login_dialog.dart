import 'package:flutter/material.dart';
import 'package:wallet_ui/wallet_ui.dart';

class PosLoginDialog extends StatelessWidget {
  const PosLoginDialog({
    required this.icon,
    required this.onOkay,
    required this.title,
    this.iconColor = kBlue,
    this.text = '',
    this.okayText = 'continuar',
    this.okayColor = Colors.grey,
    this.onCancel,
    this.cancelText = 'Atrás',
    this.cancelColor = kBlue,
    this.reversed = false,
    this.justOneButton = false,
    this.backgroundColor = kBlue,
    this.body,
    super.key,
    this.image,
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
  final Image? image;

  /// By default the Okay button is on the left side
  /// setting this to true the Okay button will be on
  /// the right side
  final bool reversed;
  final Widget? body;

  @override
  Widget build(BuildContext context) {
    final buttons = [
      _TextButton(
        onTap: onOkay,
        text: okayText.toUpperCase(),
        color: okayColor,
      ),
      const SizedBox(width: 10),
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
    ];

    return Container(
      width: double.infinity,
      color: const Color.fromARGB(255, 27, 34, 61),
      height: MediaQuery.of(context).size.width * 2.2,
      child: Stack(
        children: [
          Stack(
            children: [
              Scaffold(
                backgroundColor: const Color.fromARGB(255, 27, 34, 61),
                body: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: context.height(.05)),
                      Row(
                        children: [
                          const SizedBox(width: 10),
                          CircleAvatar(
                            backgroundColor: Colors.white.withOpacity(.2),
                            child: IconButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              icon: const Icon(
                                Icons.close,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        width: double.infinity,
                        color: const Color.fromARGB(255, 27, 34, 61),
                        child: Column(
                          children: [
                            const SizedBox(height: 10),
                            image ??
                                Icon(
                                  icon,
                                  color: iconColor,
                                  size: 40,
                                ),
                          ],
                        ),
                      ),
                      SizedBox(height: context.height(.02)),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                        ),
                        child: Column(
                          children: [
                            Text(
                              title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 25,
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
                                  color: Colors.white,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                            body ?? const SizedBox.shrink(),
                            const SizedBox(height: 20),
                            // Divider(
                            //   height: 1,
                            //   indent: 10,
                            //   endIndent: 10,
                            //   color: Colors.grey.shade300,
                            // ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              child: SizedBox(
                                height: 50,
                                child: Row(
                                  children: reversed
                                      ? buttons.reversed.toList()
                                      : buttons,
                                ),
                              ),
                            ),
                            const SizedBox(height: 15),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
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
      child: Button(
        onPressed: onTap,
        textButton: text,
      ),
    );
  }
}
