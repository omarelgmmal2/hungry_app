import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/features/home/pages/main/logic/categories/categories_bloc.dart';
import 'package:kiwi/kiwi.dart';
import '../../../../../../core/utils/app_color.dart';
import '../../../../../../core/utils/spacing.dart';
import '../../../../../../core/utils/text_style_theme.dart';

class CustomCategories extends StatefulWidget {
  const CustomCategories({super.key});

  @override
  State<CustomCategories> createState() => _CustomCategoriesState();
}

class _CustomCategoriesState extends State<CustomCategories> {
  int selectedIndex = 0;
  final bloc = KiwiContainer().resolve<CategoriesBloc>();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder(
      bloc: bloc,
      builder: (context, state) {
        if (state is GetCategoriesLoadingState) {
          return Center(
            child: CircularProgressIndicator(color: AppColor.mainColor),
          );
        } else if (state is GetCategoriesSuccessState) {
          return SizedBox(
            height: 50.h,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 19.w),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 28.w,
                    vertical: 16.h,
                  ),
                  alignment: Alignment.center,
                  height: 50.h,
                  decoration: BoxDecoration(
                    color: selectedIndex == index
                        ? AppColor.mainColor
                        : Color(0xffF3F4F6),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    state.list[index].name,
                    style: TextStyleTheme.textStyle16Medium.copyWith(
                      color: selectedIndex == index
                          ? AppColor.white
                          : AppColor.darkGrey,
                    ),
                  ),
                ),
              ),
              separatorBuilder: (context, index) => horizontalSpace(14),
              itemCount: state.list.length,
            ),
          );
        }else if(state is GetCategoriesFailedState){
          return Center(child: Text(state.msg));
        }else {
          return Center(child: Text("Failed"));
        }
      },
    );
  }
}
