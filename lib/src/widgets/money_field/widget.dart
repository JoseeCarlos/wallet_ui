import 'package:wallet_ui/wallet_ui.dart';
import 'package:flutter/material.dart';

class MoneyField extends StatelessWidget {
  const MoneyField({
    required this.controller,
    required this.onChanged,
    required this.value,
    this.enabled = true,
    this.error,
    this.fontSize = 55,
    super.key,
  });

  final MoneyController controller;
  final void Function(double value) onChanged;
  final double value;
  final String? error;
  final bool enabled;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      enabled: enabled,
      onChanged: (value) {
        final splitted = value.split(' ');
        final fixed = splitted.last.replaceAll(',', '');
        final amount = double.parse(fixed);

        onChanged(amount);
      },
      style: TextStyle(
        fontWeight: FontWeight.w300,
        fontSize: fontSize,
      ),
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        errorText: error ?? mapError(value),
        errorStyle: const TextStyle(
          fontWeight: FontWeight.w500,
          color: Colors.red,
          fontSize: 15,
        ),
        contentPadding: EdgeInsets.zero,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        errorBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
        focusedErrorBorder: InputBorder.none,
      ),
    );
  }

  String? mapError(double value) {
    if (value < 1 && !controller.allowEmtpy) {
      final currency = controller.currencySymbol;
      return 'Monto mínimo de ${currency}1';
    }
    return null;
  }
}
