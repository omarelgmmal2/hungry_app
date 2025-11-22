import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/text_style_theme.dart';

class HungryWelcomeFoodAppText extends StatelessWidget {
  const HungryWelcomeFoodAppText({super.key});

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
          "Welcome to our Food App",
          textAlign: TextAlign.center,
          style: TextStyleTheme.textStyle13Medium.copyWith(height: -1.h),
        ),
      ],
    );
  }
}
