import 'package:flutter/material.dart';
import 'package:wallet_ui/wallet_ui.dart';

class PosTheme {
  static final lightInstance = ThemeData.light(useMaterial3: true);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    primaryColor: kPrimary,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(kBlue),
        foregroundColor: WidgetStateProperty.all(Colors.white),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: kBlue,
    ),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: Colors.black,
      selectionColor: Colors.black12,
      selectionHandleColor: Colors.black,
    ),
    textTheme: lightInstance.textTheme.apply(
      displayColor: Colors.black,
      bodyColor: Colors.black,
    ),
    textButtonTheme: const TextButtonThemeData(
      style: ButtonStyle(
        overlayColor: WidgetStatePropertyAll(
          kPrimary,
        ),
        foregroundColor: WidgetStatePropertyAll(
          kPrimary,
        ),
      ),
    ),
  );

  static final darkInstance = ThemeData.light(useMaterial3: true);

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    primaryColor: kPrimary,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(kBlue),
        foregroundColor: WidgetStateProperty.all(Colors.white),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: kBlue,
    ),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: Colors.black,
      selectionColor: Colors.black12,
      selectionHandleColor: Colors.black,
    ),
    textTheme: darkInstance.textTheme.apply(
      displayColor: Colors.black,
      bodyColor: Colors.black,
    ),
    textButtonTheme: const TextButtonThemeData(
      style: ButtonStyle(
        overlayColor: WidgetStatePropertyAll(
          kPrimary,
        ),
        foregroundColor: WidgetStatePropertyAll(
          kPrimary,
        ),
      ),
    ),
  );
}
