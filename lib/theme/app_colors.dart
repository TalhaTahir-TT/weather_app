import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand
  static const Color primary = Color(0xFF0B63F6);
  static const Color accent = Color(0xFF2F8BFF);
  static const Color sun = Color(0xFFFFC107);

  // Nav / footer bars
  static const Color bar = Color(0xE6143F8C);
  static const Color barBorder = Color(0x33FFFFFF);

  // Glass surfaces
  static const Color glassDark = Color(0x992050A8);
  static const Color glassLight = Color(0xB3EAF3FF);
  static const Color glassBorder = Color(0x40FFFFFF);

  // Text
  static const Color textWhite = Colors.white;
  static const Color textMuted = Color(0xFFD6E4FF);
  static const Color textDark = Color(0xFF0F2A55);
  static const Color textDarkMuted = Color(0xFF4A5F85);

  // Temperature arrows
  static const Color hot = Color(0xFFFF6B4A);
  static const Color cold = Color(0xFF3FA9FF);

  // Background gradient (sky -> water)
  static const List<Color> sky = [
    Color(0xFF1E6FE0),
    Color(0xFF4BA3F5),
    Color(0xFF9CCBF7),
  ];
  static const Color water = Color(0xFF2A7FD6);
  static const Color mountain = Color(0xFF3F6FA8);
  static const Color mountainLight = Color(0xFF86B0DB);
  static const Color forest = Color(0xFF1F5A3A);
}
