import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/text_style_theme.dart';

class HungryAndWelcomeBackText extends StatelessWidget {
  const HungryAndWelcomeBackText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Hungry?",
          textAlign: TextAlign.center,
          style: TextStyleTheme.textStyle50Regular,
        ),
        Text(
          "Welcome Back, Discover The Fast Food",
          textAlign: TextAlign.center,
          style: TextStyleTheme.textStyle13Medium.copyWith(height: -1.h),
        ),
      ],
    );
  }
}
