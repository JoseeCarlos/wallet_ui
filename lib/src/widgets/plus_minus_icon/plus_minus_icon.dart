import 'package:flutter/material.dart';

class PlusMinusIcon extends StatelessWidget {
  const PlusMinusIcon({
    super.key,
    this.active = false,
  });

  final bool active;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 17,
      height: 17,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomLines(),
              SizedBox(width: 2.5),
              CustomLines(),
            ],
          ),
          AnimatedRotation(
            duration: const Duration(milliseconds: 200),
            turns: active ? .25 : 0,
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomLines(
                  inverted: true,
                ),
                SizedBox(height: 2.5),
                CustomLines(
                  inverted: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CustomLines extends StatelessWidget {
  const CustomLines({
    super.key,
    this.inverted = false,
  });

  final bool inverted;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: inverted ? 2 : 6,
        height: inverted ? 6 : 2,
        decoration: BoxDecoration(
          color: Colors.grey.shade400,
          borderRadius: BorderRadius.circular(99),
        ),
      ),
    );
  }
}
