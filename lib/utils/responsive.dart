import 'package:flutter/material.dart';

class Responsive {
  static double scale(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    if (w >= 1200) return 1.4;   // TV / شاشات كبيرة
    if (w >= 800)  return 1.2;   // تابلت أفقي
    if (w >= 600)  return 1.0;   // تابلت
    return 0.9;                  // هاتف
  }

  static bool isTv(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1200;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600;

  static double heroHeight(BuildContext context) =>
      isTv(context) ? 400 : isTablet(context) ? 320 : 240;

  static double posterWidth(BuildContext context) =>
      isTv(context) ? 180 : isTablet(context) ? 150 : 120;

  static double posterHeight(BuildContext context) =>
      isTv(context) ? 260 : isTablet(context) ? 220 : 170;

  static double rowHeight(BuildContext context) =>
      posterHeight(context) + 50;

  static int gridColumns(BuildContext context) =>
      isTv(context) ? 6 : isTablet(context) ? 4 : 3;
}
