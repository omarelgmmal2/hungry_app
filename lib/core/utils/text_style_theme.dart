import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_color.dart';
import 'font_weight_helper.dart';

class TextStyleTheme {

  static TextStyle textStyle50Regular = GoogleFonts.luckiestGuy(
    fontSize: 50.sp,
    fontWeight: FontWeightHelper.regular,
    color: AppColor.mainColor,
  );

  static TextStyle textStyle32Regular = GoogleFonts.reemKufiInk(
    fontSize: 32.sp,
    fontWeight: FontWeightHelper.regular,
    color: AppColor.mainColor,
  );

  static TextStyle textStyle18Medium = GoogleFonts.roboto(
    fontSize: 18.sp,
    fontWeight: FontWeightHelper.medium,
    color: AppColor.black,
  );

  static TextStyle textStyle18SemiBold = GoogleFonts.roboto(
    fontSize: 18.sp,
    fontWeight: FontWeightHelper.semiBold,
    color: AppColor.black,
  );

  static TextStyle textStyle20SemiBold = GoogleFonts.roboto(
    fontSize: 20.sp,
    fontWeight: FontWeightHelper.semiBold,
    color: Colors.black87,
  );

  static TextStyle textStyle13Bold = GoogleFonts.roboto(
    fontSize: 13.sp,
    fontWeight: FontWeightHelper.bold,
    color: AppColor.mainColor,
  );

  static TextStyle textStyle11 = GoogleFonts.roboto(
    fontSize: 11.sp,
    color: Colors.black54,
  );

  static TextStyle textStyle16Medium = GoogleFonts.inter(
    fontSize: 16.sp,
    fontWeight: FontWeightHelper.medium,
    color: AppColor.darkGrey,
  );

  static TextStyle textStyle16MediumRoboto = GoogleFonts.roboto(
    fontSize: 16.sp,
    fontWeight: FontWeightHelper.medium,
    color: AppColor.black,
  );

  static TextStyle textStyle16extraBoldRoboto = GoogleFonts.roboto(
    fontSize: 16.sp,
    fontWeight: FontWeightHelper.extraBold,
    color: AppColor.black,
  );

  static TextStyle textStyle15bold = GoogleFonts.roboto(
    fontSize: 15.sp,
    fontWeight: FontWeightHelper.bold,
    color: AppColor.mainColor,
  );

  static TextStyle textStyle12bold = GoogleFonts.roboto(
    fontSize: 12.sp,
    fontWeight: FontWeightHelper.bold,
    color: AppColor.mainColor,
  );

  static TextStyle textStyle12Medium = GoogleFonts.roboto(
    fontSize: 12.sp,
    fontWeight: FontWeightHelper.medium,
    color: AppColor.white,
  );

  static TextStyle textStyle18MediumPoppins = GoogleFonts.poppins(
    fontSize: 18.sp,
    fontWeight: FontWeightHelper.medium,
    color: AppColor.darkGrey,
  );

  static TextStyle textStyle13Medium = GoogleFonts.roboto(
    fontSize: 13.sp,
    fontWeight: FontWeightHelper.medium,
    color: AppColor.mainColor,
  );

}