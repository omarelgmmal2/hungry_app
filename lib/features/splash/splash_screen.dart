import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hungry/core/design/app_image.dart';
import 'package:hungry/core/logic/helper_methods.dart';
import 'package:hungry/core/utils/app_color.dart';
import 'package:hungry/core/utils/app_images.dart';
import 'package:hungry/core/utils/spacing.dart';
import 'package:hungry/core/utils/text_style_theme.dart';
import 'package:hungry/features/home/ui/home_screen.dart';
import 'package:hungry/features/login/logic/login_bloc.dart';
import 'package:hungry/features/login/ui/login_screen.dart';
import '../../core/logic/cache_helper.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();
    Future.delayed(
      Duration(milliseconds: 200),
      () => setState(() => _opacity = 1.0),
    );
    Future.delayed(Duration(seconds: 2), () async {
      navigateTo(
        toPage: BlocProvider(
          create: (context) => LoginBloc(),
          child: await CacheHelper().isAuth() ? HomeScreen() : LoginScreen(),
        ),
        isRemove: true,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(gradient: AppColor.linearGradient),
      child: Scaffold(
        backgroundColor: AppColor.green,
        body: Center(
          child: AnimatedOpacity(
            duration: Duration(seconds: 1),
            opacity: _opacity,
            curve: Curves.easeInOut,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                verticalSpace(280),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.8, end: 1.0),
                  duration: Duration(milliseconds: 800),
                  curve: Curves.easeOutBack,
                  builder: (context, scale, child) =>
                      Transform.scale(scale: scale, child: child),
                  child: Text(
                    "Hungry?",
                    style: TextStyleTheme.textStyle50Regular.copyWith(
                      color: AppColor.white,
                    ),
                  ),
                ),
                Spacer(),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 40, end: 0),
                  duration: Duration(milliseconds: 900),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, child) => Transform.translate(
                    offset: Offset(0, value),
                    child: child,
                  ),
                  child: AppImage(AppImages.splash),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
