import 'package:flutter/material.dart';

class AppThemeData {
  static ThemeData lightMode = ThemeData(
    colorScheme: const ColorScheme.light(
      surface: Color(0xffF1F2F3),
      primary: Color(0xffFFFFFF),
      inversePrimary: Color(0xffD2D3DA),
      secondary: Color(0xff4B5EFC),
      tertiary: Color.fromARGB(255, 0, 0, 0),
    ),
  );
  static ThemeData darkMode = ThemeData(
    colorScheme: const ColorScheme.dark(
      surface: Colors.black,
      primary: Color(0xff2E2F38),
      inversePrimary: Color(0xff4E505F),
      secondary: Color(0xff4B5EFC),
      tertiary: Colors.white,
    ),
  );
}
