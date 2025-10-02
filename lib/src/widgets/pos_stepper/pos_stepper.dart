import 'package:flutter/material.dart';
import 'package:wallet_ui/wallet_ui.dart';

class PosStepper extends StatelessWidget {
  const PosStepper({
    required this.asset,
    required this.width,
    required this.steps,
    required this.currentStep,
    required this.activeColor,
    required this.inactiveColor,
    required this.completedColor,
    super.key,
  });

  final String asset;
  final double width;
  final List<dynamic> steps;
  final int currentStep;
  final Color activeColor;
  final Color inactiveColor;
  final Color completedColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.only(
        left: 20,
        right: 20,
      ),
      child: Row(children: buildSteps()),
    );
  }

  List<Widget> buildSteps() {
    final widgets = steps.map(
      (e) {
        final index = steps.indexOf(e);

        return <Widget>[
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: currentStep == index ? 40 : 15,
            height: currentStep == index ? 40 : 15,
            padding: EdgeInsets.zero,
            decoration: BoxDecoration(
              color: currentStep == index
                  ? activeColor
                  : currentStep > index
                      ? completedColor
                      : inactiveColor,
              borderRadius: BorderRadius.circular(30),
            ),
            child: currentStep == index
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: Image.asset(
                      asset,
                      fit: BoxFit.cover,
                    ),
                  )
                : currentStep > index
                    ? const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 10,
                      )
                    : const SizedBox.shrink(),
          ),
          if (index < steps.length - 1) ...[
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 5,
                ),
                child: DottedDivider(
                  gradient: LinearGradient(
                    colors: [
                      if (currentStep > index) completedColor,
                      if (currentStep <= index) inactiveColor,
                      if (currentStep > (index + 1)) completedColor,
                      if (!(currentStep > (index + 1))) inactiveColor,
                    ],
                    stops: const [.3, .6],
                  ),
                ),
              ),
            ),
          ],
        ];
      },
    );
    final fullList = widgets.toList();
    final list = <Widget>[];
    for (final item in fullList) {
      list.addAll(item);
    }
    return list;
  }
}
