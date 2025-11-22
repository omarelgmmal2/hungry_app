import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/design/app_image.dart';
import '../../../../../../core/utils/app_color.dart';
import '../../../../../../core/utils/app_images.dart';
import '../../../../../../core/utils/text_style_theme.dart';

class CustomTopSectionTextAndImage extends StatelessWidget {
  const CustomTopSectionTextAndImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 19.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Hungry?", style: TextStyleTheme.textStyle50Regular),
              Text(
                "Hello, Omar Elgmmal",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyleTheme.textStyle18MediumPoppins.copyWith(
                  height: -1.h,
                ),
              ),
            ],
          ),
          Container(
            height: 50.h,
            width: 50.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColor.mainColor,
              border: Border.all(
                color: Color(0xff066137).withValues(alpha: 0.92),
              ),
            ),
            child: AppImage(AppImages.splash, fit: BoxFit.scaleDown),
          ),
        ],
      ),
    );
  }
}
