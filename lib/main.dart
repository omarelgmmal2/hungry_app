import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hungry/core/logic/helper_methods.dart';
import 'package:hungry/features/login/ui/login_screen.dart';
import 'core/kiwi.dart';
import 'core/logic/cache_helper.dart';
import 'core/logic/dio_helper.dart';
import 'core/utils/app_color.dart';
import 'hungry_app.dart';

void main() async{
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: AppColor.mainColor,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  WidgetsFlutterBinding.ensureInitialized();
  DioHelper.onTokenExpired = () {
    CacheHelper().deleteAllSecureData();
    navigateTo(toPage: LoginScreen());
  };
  await CacheHelper.init();
  initKiwi();
  runApp(const HungryApp());
}