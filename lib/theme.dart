import 'package:flutter/material.dart';

class AppColors {
  static const bgDark     = Color(0xFF120A14);
  static const bgPanel    = Color(0xFF1E1424);
  static const bgPanel2   = Color(0xFF2A1B32);
  static const accentPink = Color(0xFFFF4D8D);
  static const textWhite  = Color(0xFFFFFFFF);
  static const textMuted  = Color(0xFFB8A9C2);
  static const focusGlow  = Color(0xFFFF4D8D);
}

ThemeData buildTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.bgDark,
    primaryColor: AppColors.accentPink,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.accentPink,
      surface: AppColors.bgPanel,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.bgPanel,
      elevation: 0,
      titleTextStyle: TextStyle(
        color: AppColors.textWhite, fontSize: 20, fontWeight: FontWeight.bold),
    ),
    // إبراز العناصر عند التركيز بالريموت
    focusColor: AppColors.focusGlow,
  );
}
