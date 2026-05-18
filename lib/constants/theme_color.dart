import 'package:flutter/material.dart';
import '../constants/color_constants.dart';

ThemeData? activeTheme;

final lightTheme = ThemeData(
  primaryColor: const Color(0xFF155DFC),
  brightness: Brightness.light,
  scaffoldBackgroundColor: ColorConstants.colorFFFFFF,
  colorScheme: ColorScheme.fromSwatch(
    primarySwatch: primaryColor,
    backgroundColor: ColorConstants.colorFFFFFF,
  ),
);

MaterialColor primaryColor = const MaterialColor(0xFF155DFC, <int, Color>{
  50: Color(0xFF155DFC),
  100: Color(0xFF155DFC),
  200: Color(0xFF155DFC),
  300: Color(0xFF155DFC),
  400: Color(0xFF155DFC),
  500: Color(0xFF155DFC),
  600: Color(0xFF155DFC),
  700: Color(0xFF155DFC),
  800: Color(0xFF155DFC),
  900: Color(0xFF155DFC),
});
