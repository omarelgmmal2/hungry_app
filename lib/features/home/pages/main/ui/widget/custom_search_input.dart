import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/design/app_input.dart';
import '../../../../../../core/utils/app_color.dart';

class CustomSearchInput extends StatelessWidget {
  const CustomSearchInput({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 19.w, right: 19.w, top: 17.h, bottom: 41.h),
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 4),
            blurRadius: 19,
            color: Color(0xff000000).withValues(alpha: .15),
            spreadRadius: 0,
          ),
        ],
      ),
      child: AppInput(
        hintText: "Search",
        prefixIcon: Icon(CupertinoIcons.search),
        keyboardType: TextInputType.text,
        textInputAction: TextInputAction.search,
      ),
    );
  }
}
