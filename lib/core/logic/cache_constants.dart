import 'package:hungry/core/utils/extensions.dart';

import 'cache_helper.dart';

class CacheConstants {
  static const String token = "token";
  static const String refreshTokenPath = "refreshTokenPath";

  // API BaseUrl

  static const String baseUrl = "https://sonic-zdi0.onrender.com/api/";

  // APIS EndPoint

  static const String loginEndPoint = "login";
  static const String registerEndPoint = "register";
  static const String categoriesEndPoint = "categories";
  static const String productsEndPoint = "products";
  static const String toppingsEndPoint = "toppings";
  static const String sideOptionsEndPoint = "side-options";
  static const String cartEndPoint = "cart";
  static const String cartAddEndPoint = "cart/add";
  static const String cartRemoveEndPoint = "cart/remove/";

}

bool isLoggedInUser = false;

checkedIsLoggedInUser()async{
  String? userToken = await CacheHelper().getSecureUserToken();
  if(!userToken.isNullOrEmpty()){
    isLoggedInUser = true;
  }else{
    isLoggedInUser = false;
  }
}