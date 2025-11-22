import 'package:flutter/material.dart';

class AppColor {
  static Color mainColor = Color(0xff08431D);
  static Color black = Color(0xff1A1A1A);
  static Color white = Color(0xffFFFFFF);
  static Color grey = Color(0xff808080);
  static Color darkGrey = Color(0xff6A6A6A);
  static Color yellow = Color(0xffFFA928);
  static Color unselectedItemColor = Color(0xffAED489);
  static Color green = Colors.green.withValues(alpha: 0.1).withAlpha(1);
  static Gradient linearGradient = LinearGradient(
    colors: [
      AppColor.mainColor.withValues(alpha: 0.9),
      AppColor.mainColor.withValues(alpha: 0.8),
      AppColor.mainColor.withValues(alpha: 0.7),
      AppColor.mainColor.withValues(alpha: 0.6),
      AppColor.mainColor.withValues(alpha: 0.5),
      AppColor.mainColor.withValues(alpha: 0.4),
      AppColor.mainColor.withValues(alpha: 0.3),
      AppColor.mainColor.withValues(alpha: 0.2),
      AppColor.mainColor.withValues(alpha: 0.1),
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}