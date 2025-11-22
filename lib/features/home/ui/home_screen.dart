import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/features/home/pages/cart/ui/cart_screen.dart';
import 'package:hungry/features/home/pages/main/ui/main_screen.dart';
import 'package:hungry/features/home/pages/order_history/ui/order_history_screen.dart';
import 'package:hungry/features/home/pages/profile/ui/profile_screen.dart';
import '../../../core/utils/app_color.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  List<Widget> pages = [
    MainScreen(),
    CartScreen(),
    OrderHistoryScreen(),
    ProfileScreen(),
  ];

  List<String> titles = ["Main", "Cart", "Order History", "Profile"];

  List<IconData> icons = [
    CupertinoIcons.home,
    CupertinoIcons.cart,
    CupertinoIcons.conversation_bubble,
    CupertinoIcons.profile_circled,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: SafeArea(
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.r),
            topRight: Radius.circular(30.r),
          ),
          child: SizedBox(
            height: 70.h,
            child: BottomNavigationBar(
              unselectedLabelStyle: TextStyle(fontSize: 10.sp),
              selectedLabelStyle: TextStyle(fontSize: 12.sp),
              backgroundColor: AppColor.mainColor,
              unselectedItemColor: AppColor.unselectedItemColor,
              selectedItemColor: AppColor.white,
              currentIndex: currentIndex,
              type: BottomNavigationBarType.fixed,
              onTap: (value) {
                setState(() {
                  currentIndex = value;
                });
              },
              items: List.generate(
                pages.length,
                (index) => BottomNavigationBarItem(
                  icon: Icon(
                    icons[index],
                    color: currentIndex == index
                        ? AppColor.white
                        : AppColor.unselectedItemColor,
                  ),
                  label: titles[index],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
