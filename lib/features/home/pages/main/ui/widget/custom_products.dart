import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/design/app_image.dart';
import 'package:hungry/core/logic/helper_methods.dart';
import 'package:hungry/core/utils/app_color.dart';
import 'package:hungry/core/utils/spacing.dart';
import 'package:hungry/core/utils/text_style_theme.dart';
import 'package:hungry/features/home/pages/main/logic/products/products_bloc.dart';
import 'package:hungry/features/home/pages/main/ui/widget/product_details_view.dart';
import 'package:kiwi/kiwi.dart';

class CustomProducts extends StatefulWidget {
  const CustomProducts({super.key});

  @override
  State<CustomProducts> createState() => _CustomProductsState();
}

class _CustomProductsState extends State<CustomProducts> {
  final bloc = KiwiContainer().resolve<ProductsBloc>();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder(
      bloc: bloc,
      builder: (context, state) {
        if (state is GetProductsLoadingState) {
          return Center(
            child: CircularProgressIndicator(color: AppColor.mainColor),
          );
        } else if (state is GetProductsSuccessState) {
          return GridView.builder(
            padding: EdgeInsets.only(right: 19.w, left: 19.w, bottom: 5.h),
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.64,
              mainAxisSpacing: 10.h,
              crossAxisSpacing: 10.w,
            ),
            itemCount: state.list.length,
            itemBuilder: (context, index) => GestureDetector(
              onTap: () {
                navigateTo(
                  toPage: ProductDetailsView(model: state.list[index]),
                );
              },
              child: Container(
                padding: EdgeInsets.only(left: 11.w, right: 11.w, bottom: 14.h),
                width: 185.w,
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.circular(20.r),
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(0, 6),
                      blurRadius: 17,
                      color: Color(0xff000000).withValues(alpha: .13),
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: AppImage(
                        state.list[index].image,
                        height: 135.h,
                        width: 130.w,
                        fit: BoxFit.scaleDown,
                      ),
                    ),
                    Text(
                      state.list[index].name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyleTheme.textStyle13Bold,
                    ),
                    Text(
                      state.list[index].description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyleTheme.textStyle11,
                    ),
                    verticalSpace(9),
                    Row(
                      children: [
                        Icon(Icons.star, size: 16, color: AppColor.yellow),
                        horizontalSpace(5),
                        Text(
                          state.list[index].rating,
                          style: TextStyleTheme.textStyle15bold,
                        ),
                        Spacer(),
                        InkWell(
                          onTap: () {},
                          child: Icon(
                            CupertinoIcons.heart,
                            color: AppColor.mainColor,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        } else if (state is GetProductsFailedState) {
          return Center(child: Text(state.msg));
        } else {
          return Center(child: Text("Failed"));
        }
      },
    );
  }
}
