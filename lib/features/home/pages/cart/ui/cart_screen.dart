import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/design/app_image.dart';
import 'package:hungry/core/utils/app_color.dart';
import 'package:hungry/core/utils/spacing.dart';
import 'package:hungry/core/utils/text_style_theme.dart';
import 'package:hungry/features/home/pages/cart/logic/get_all_cart/cart_bloc.dart';
import 'package:hungry/features/home/pages/cart/logic/remove_cart/remove_cart_bloc.dart';
import 'package:kiwi/kiwi.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final bloc = KiwiContainer().resolve<CartBloc>();
  final removeCartBloc = KiwiContainer().resolve<RemoveCartBloc>();
  List<int> counts = [];

  @override
  void initState() {
    bloc.add(CartEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Cart", style: TextStyleTheme.textStyle20SemiBold),
        automaticallyImplyLeading: true,
      ),
      body: BlocBuilder(
        bloc: bloc,
        builder: (context, state) {
          if (state is GetCartLoadingState) {
            return Center(
              child: CircularProgressIndicator(color: AppColor.mainColor),
            );
          } else if (state is GetCartSuccessState) {
            if (state.list.isEmpty) {
              return Center(child: Text("Your cart is empty"));
            }
            if (counts.length != state.list.length) {
              counts = List.generate(state.list.length, (_) => 1);
            }
            return ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 19.w, vertical: 20.h),
              clipBehavior: Clip.none,
              itemCount: state.list.length,
              physics: BouncingScrollPhysics(),
              itemBuilder: (context, index) => AnimatedContainer(
                width: 386.w,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                margin: EdgeInsets.only(bottom: 16.h),
                duration: Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.circular(20.r),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 10,
                      offset: Offset(3, 3),
                      color: Colors.black.withValues(alpha: 0.2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppImage(state.list[index].image, width: 80.w),
                          Text(
                            state.list[index].name,
                            style: TextStyleTheme.textStyle15bold,
                          ),
                          Text(
                            state.list[index].price,
                            style: TextStyleTheme.textStyle15bold,
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  if (counts[index] > 1) {
                                    setState(() {
                                      counts[index]--;
                                    });
                                  }
                                },
                                child: CircleAvatar(
                                  radius: 15,
                                  backgroundColor: AppColor.mainColor,
                                  child: Icon(
                                    CupertinoIcons.minus,
                                    color: Colors.white,
                                    size: 15,
                                  ),
                                ),
                              ),
                              horizontalSpace(20),
                              Text(
                                counts[index].toString(),
                                style: TextStyleTheme.textStyle20SemiBold,
                              ),
                              horizontalSpace(20),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    counts[index]++;
                                  });
                                },
                                child: CircleAvatar(
                                  radius: 15,
                                  backgroundColor: AppColor.mainColor,
                                  child: Icon(
                                    CupertinoIcons.add,
                                    color: Colors.white,
                                    size: 15,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          verticalSpace(40),
                          GestureDetector(
                            onTap: () {
                              removeCartBloc.add(
                                RemoveCartEvent(id: state.list[index].itemId),
                              );
                            },
                            child: Container(
                              height: 40.h,
                              width: 100.w,
                              decoration: BoxDecoration(
                                color: AppColor.mainColor,
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Center(
                                child: Text(
                                  'Remove',
                                  style: TextStyle(color: AppColor.white),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          } else if (state is GetCartFailedState) {
            return Center(child: Text(state.msg));
          } else {
            return Center(child: Text("No Data"));
          }
        },
      ),
    );
  }
}
