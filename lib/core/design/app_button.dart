import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/utils/app_color.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final ButtonStyle? style;
  final TextStyle? textStyle;
  final Widget? icon;
  final bool? isLoading;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.style,
    this.textStyle,
    this.icon,
    this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: style,
      onPressed: onPressed,
      icon: icon,
      label: isLoading == true ? SizedBox(
        height: 20.h,
          width: 20.h,
          child: CircularProgressIndicator(
            color: AppColor.white,
          ),
      ) : Text(
        text,
        style: textStyle,
      ),
    );
  }
}
