import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/app_color.dart';
import '../utils/text_style_theme.dart';

class AppInput extends StatefulWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final TextInputType? keyboardType;
  final void Function(String)? onFieldSubmitted;
  final String? hintText;
  final String? Function(String?)? validator;
  final TextInputAction? textInputAction;
  final bool isPassword;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final double paddingBottom, paddingTop;
  final int? maxLines;
  final Function(String)? onChanged;
  const AppInput({
    super.key,
    this.controller,
    this.focusNode,
    this.keyboardType,
    this.onFieldSubmitted,
    this.hintText,
    this.validator,
    this.textInputAction,
    this.isPassword = false,
    this.suffixIcon,
    this.paddingBottom = 0,
    this.paddingTop = 0,
    this.onChanged,
    this.maxLines,
    this.prefixIcon,
  });

  @override
  State<AppInput> createState() => _AppInputState();
}

class _AppInputState extends State<AppInput> {

  bool isPasswordHidden = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
      EdgeInsets.only(
          bottom: widget.paddingBottom.h,
          top: widget.paddingTop.h,
      ),
      child: TextFormField(
        maxLines: isPasswordHidden ? 1 : (widget.maxLines ?? 1),
        onChanged: widget.onChanged,
        style: TextStyleTheme.textStyle13Medium,
        controller: widget.controller,
        cursorHeight: 17.h,
        cursorColor: AppColor.mainColor,
        onTapOutside: (event) => FocusManager.instance.primaryFocus?.unfocus(),
        decoration: InputDecoration(
          fillColor: AppColor.white,
          filled: true,
          hintText: widget.hintText,
          hintStyle: TextStyleTheme.textStyle13Medium,
          prefixIcon: widget.prefixIcon,
          suffixIcon: widget.isPassword ? IconButton(
            icon: Icon(
              isPasswordHidden ? Icons.visibility_off : Icons.visibility,
              color: AppColor.grey,
            ),
            onPressed: () {
              isPasswordHidden = !isPasswordHidden;
              setState(() {});
            },
          ) : widget.suffixIcon,
        ),
        focusNode: widget.focusNode,
        keyboardType: widget.keyboardType,
        obscureText: isPasswordHidden && widget.isPassword,
        onFieldSubmitted: widget.onFieldSubmitted,
        validator: widget.validator,
        textInputAction: widget.textInputAction,
      ),
    );
  }
}
