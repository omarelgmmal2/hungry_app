import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/design/app_button.dart';
import 'package:hungry/core/design/app_image.dart';
import 'package:hungry/core/utils/spacing.dart';
import 'package:hungry/core/utils/text_style_theme.dart';
import 'package:hungry/features/home/pages/cart/logic/add_cart/add_cart_bloc.dart';
import 'package:hungry/features/home/pages/cart/models/add_cart_model.dart';
import 'package:hungry/features/home/pages/main/models/Products_model.dart';
import 'package:kiwi/kiwi.dart';
import '../../../../../../core/utils/app_color.dart';
import 'custom_side_options.dart';
import 'custom_toppings.dart';

class ProductDetailsView extends StatefulWidget {
  final ProductsModel model;

  const ProductDetailsView({super.key, required this.model});

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  double slideValue = 0.5;
  List<int> selectedToppingsIndex = [];
  List<int> selectedSideOptionsIndex = [];
  final bloc = KiwiContainer().resolve<AddCartBloc>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: true),
      bottomNavigationBar: Container(
        margin: EdgeInsets.symmetric(horizontal: 20.w),
        height: 100.h,
        width: double.infinity.w,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Total", style: TextStyleTheme.textStyle18SemiBold),
                Text(
                  "\$ ${widget.model.price}",
                  style: TextStyleTheme.textStyle32Regular,
                ),
              ],
            ),
            BlocBuilder(
              bloc: bloc,
              builder: (context, state) {
                if (state is AddCartLoadingState) {
                  return Center(
                    child: CircularProgressIndicator(color: AppColor.mainColor),
                  );
                }
                return AppButton(
                  text: "Add To Cart",
                  icon: Icon(CupertinoIcons.cart, color: AppColor.white),
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    fixedSize: Size(200.w, 70.h),
                    backgroundColor: AppColor.mainColor,
                  ),
                  textStyle: TextStyleTheme.textStyle13Medium.copyWith(
                    color: AppColor.white,
                  ),
                  onPressed: () {
                    final cartItem = AddCartModel(
                      productId: widget.model.id,
                      quantity: 1,
                      spicy: slideValue,
                      toppings: selectedToppingsIndex,
                      sideOptions: selectedSideOptionsIndex,
                    );
                    bloc.add(AddCartEvent(model: cartItem));
                  },
                );
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppImage(
                widget.model.image,
                fit: BoxFit.scaleDown,
                height: 200.h,
                width: double.infinity.w,
              ),
              Slider(
                min: 0,
                max: 1,
                value: slideValue,
                onChanged: (value) {
                  setState(() {
                    slideValue = value;
                  });
                },
                inactiveColor: Colors.grey.shade900.withValues(alpha: 0.2),
                activeColor: AppColor.mainColor.withValues(alpha: 0.7),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Cold 🥶', style: TextStyleTheme.textStyle12bold),
                    horizontalSpace(100),
                    Text('Hot🌶️', style: TextStyleTheme.textStyle12bold),
                  ],
                ),
              ),
              verticalSpace(16),
              Text(widget.model.name, style: TextStyleTheme.textStyle13Bold),
              verticalSpace(16),
              Text(
                widget.model.description,
                style: TextStyleTheme.textStyle13Medium,
              ),
              verticalSpace(16),
              Row(
                children: [
                  Icon(Icons.star, size: 16, color: AppColor.yellow),
                  horizontalSpace(5),
                  Text(
                    widget.model.rating,
                    style: TextStyleTheme.textStyle15bold,
                  ),
                ],
              ),
              verticalSpace(50),
              Text("Toppings", style: TextStyleTheme.textStyle18SemiBold),
              verticalSpace(9),
              CustomToppings(selectedToppingsIndex: []),
              verticalSpace(50),
              Text("Side options", style: TextStyleTheme.textStyle18SemiBold),
              verticalSpace(9),
              CustomSideOptions(selectedSideOptionsIndex: []),
              verticalSpace(20),
            ],
          ),
        ),
      ),
    );
  }
}
