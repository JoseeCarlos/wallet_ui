import 'dart:math';

import 'package:flutter/material.dart';
import 'package:wallet_ui/wallet_ui.dart';

/// A custom TextEditingController for currency input.
///
/// `currencySymbol` is your currency symbol.
///
/// Default `R\$`
///
/// `decimalSymbol` is the decimal separator symbol.
///
/// Default `,`
///
/// `thousandSymbol` is the thousand separator symbol.
///
/// @Default `.`
///
/// `initDoubleValue` is the optional initial value in double format.
///
/// Default `null`
///
/// `initIntValue` is the optional initial value in int format.
/// 'll be divided by 100 before being presented.
///
/// Default `null`
///
/// `numberOfDecimals` lets you define the max number
///  of decimal digits to be presented.
///
/// Default `2`
///
/// `maxDigits` lets you define the max number of digits to be presented.
///
/// Default `15`
///
/// `currencyOnLeft` lets you define if the symbol
///  will be on left or right of the value.
///
/// Default `true`
///
/// `enableNegative` lets you define if the user can set negative values.
///
/// Default `true`
///
/// `currencySeparator` lets you define the separator
/// between the symbol and the value.
///
/// Default ` `
///
class MoneyController extends TextEditingController {
  MoneyController({
    double fontSize = 55,
    String currencySymbol = r'$',
    String decimalSymbol = '.',
    String thousandSymbol = ',',
    String currencySeparator = ' ',
    double? initDoubleValue,
    int? initIntValue,
    int maxDigits = 15,
    int numberOfDecimals = 0,
    bool currencyOnLeft = true,
    bool enableNegative = false,
    bool allowEmpty = false,
  })  : assert(
          !(initDoubleValue != null && initIntValue != null),
          "You must set either 'initDoubleValue' or 'initIntValue' parameter",
        ),
        _fontSize = fontSize,
        _currencySymbol = currencySymbol,
        _decimalSymbol = decimalSymbol,
        _thousandSymbol = thousandSymbol,
        _currencySeparator = currencySeparator,
        _maxDigits = maxDigits,
        _numberOfDecimals = numberOfDecimals,
        _currencyOnLeft = currencyOnLeft,
        _enableNegative = enableNegative,
        allowEmtpy = allowEmpty {
    if (initDoubleValue != null) {
      _value = initDoubleValue;
      initValue();
    } else if (initIntValue != null) {
      _value = initIntValue / 100;
      initValue();
    }
    addListener(_listener);
  }

  final double _fontSize;
  final int _maxDigits;
  final int _numberOfDecimals;
  final String _currencySymbol;
  final String _decimalSymbol;
  final String _thousandSymbol;
  final String _currencySeparator;
  final bool _currencyOnLeft;
  final bool _enableNegative;
  final bool allowEmtpy;
  String _previewsText = '';
  double _value = 0;

  final _onlyNumbersRegex = RegExp(r'[^\d]');
  bool _isNegative = false;

  double get doubleValue => _value.toPrecision(_numberOfDecimals);
  String get currencySymbol => _currencySymbol;
  String get decimalSymbol => _decimalSymbol;
  String get thousandSymbol => _thousandSymbol;
  int get intValue =>
      (_isNegative ? -1 : 1) *
      (int.tryParse(_getOnlyNumbers(string: text) ?? '') ?? 0);

  void _listener() {
    late String clearText;

    if (_currencyOnLeft) {
      clearText = (_getOnlyNumbers(string: text) ?? '').trim();
    } else {
      if (text.lastChars(1).isNumeric()) {
        clearText = (_getOnlyNumbers(string: text) ?? '').trim();
      } else {
        clearText =
            (_getOnlyNumbers(string: text) ?? '').trim().allBeforeLastN(1);
      }
    }

    if (text.isEmpty) {
      zeroValue();
      return;
    }

    if (_previewsText == text) {
      _setSelectionBy(offset: text.length);
      return;
    }

    checkNegative();

    if (clearText.length > _maxDigits) {
      text = _previewsText;
      return;
    }

    _value = _getDoubleValueFor(string: clearText);

    final maskedValue = _composeCurrency(_applyMaskTo(value: _value));

    _previewsText = maskedValue;

    text = maskedValue;

    _setSelectionBy(offset: text.length);
  }

  void initValue() {
    if (_value < 0) {
      if (!_enableNegative) {
        _value = _value * -1;
      } else {
        _isNegative = true;
      }
    }
    _previewsText = _composeCurrency(_applyMaskTo(value: _value));
    text = _previewsText;
    _setSelectionBy(offset: text.length);
  }

  void reset() {
    text = '$_currencySymbol ${0.00}';
  }

  void changeValue(String value) {
    text = '$_currencySymbol $value';
  }

  void checkNegative() {
    if (_enableNegative) {
      _isNegative = text.startsWith('-');
    } else {
      _isNegative = false;
    }
  }

  void _setSelectionBy({required int offset}) {
    selection = TextSelection.fromPosition(TextPosition(offset: offset));
  }

  void zeroValue() {
    _value = 0;
    text = '';
  }

  String? _getOnlyNumbers({String? string}) =>
      string?.replaceAll(_onlyNumbersRegex, '');

  double _getDoubleValueFor({required String string}) {
    return (_isNegative ? -1 : 1) *
        (double.tryParse(string) ?? 0.0) /
        pow(10, _numberOfDecimals);
  }

  String _composeCurrency(String value) {
    return _currencyOnLeft
        ? '$_currencySymbol$_currencySeparator$value'
        : '$value$_currencySeparator$_currencySymbol';
  }

  String _applyMaskTo({required double value}) {
    final textRepresentation = value
        .toStringAsFixed(_numberOfDecimals)
        .replaceAll('.', '')
        .replaceAll('-', '')
        .split('')
        .reversed
        .toList(growable: true);

    textRepresentation.insert(_numberOfDecimals, _decimalSymbol);

    var thousandPositionSymbol = _numberOfDecimals + 4;
    while (textRepresentation.length > thousandPositionSymbol) {
      textRepresentation.insert(thousandPositionSymbol, _thousandSymbol);
      thousandPositionSymbol += 4;
    }

    return textRepresentation.reversed.join();
  }

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    required bool withComposing,
    TextStyle? style,
  }) {
    final [currency, amount] = text.split(' ');
    final isEmpty = amount == '0.00';
    final fixed = amount.replaceAll(',', '');
    final isLessThanOne = (double.parse(fixed) < 1) && !allowEmtpy;
    final styleColor = style?.color;
    final globalColor = styleColor == Colors.black ? null : styleColor;

    final spans = [
      TextSpan(
        text: '$currency ',
        style: TextStyle(
          color: globalColor ??
              (isLessThanOne && !isEmpty ? Colors.red : Colors.indigo.shade900),
        ),
      ),
      TextSpan(
        text: amount,
        style: TextStyle(
          color: globalColor ??
              (isEmpty
                  ? Colors.grey.shade300
                  : isLessThanOne
                      ? Colors.red
                      : Colors.indigo.shade900),
        ),
      ),
    ];
    return TextSpan(
      children: spans,
      style: TextStyle(
        fontWeight: FontWeight.w300,
        fontSize: _fontSize,
      ),
    );
  }

  @override
  void dispose() {
    removeListener(_listener);
    super.dispose();
  }
}
