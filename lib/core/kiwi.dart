import 'package:hungry/features/home/pages/cart/logic/add_cart/add_cart_bloc.dart';
import 'package:hungry/features/home/pages/cart/logic/get_all_cart/cart_bloc.dart';
import 'package:hungry/features/home/pages/cart/logic/remove_cart/remove_cart_bloc.dart';
import 'package:hungry/features/home/pages/main/logic/categories/categories_bloc.dart';
import 'package:hungry/features/home/pages/main/logic/products/products_bloc.dart';
import 'package:hungry/features/home/pages/main/logic/side_options/side_options_bloc.dart';
import 'package:hungry/features/home/pages/main/logic/toppings/toppings_bloc.dart';
import 'package:kiwi/kiwi.dart';
import '../features/login/logic/login_bloc.dart';
import '../features/register/logic/register_bloc.dart';


void initKiwi() {
  KiwiContainer container = KiwiContainer();
  container.registerFactory((container) => LoginBloc());
  container.registerFactory((container) => RegisterBloc());
  container.registerFactory((container) => AddCartBloc());
  container.registerFactory((container) => CartBloc());
  container.registerFactory((container) => RemoveCartBloc());
  container.registerSingleton((container) => CategoriesBloc()..add(CategoriesEvent()));
  container.registerSingleton((container) => ProductsBloc()..add(ProductsEvent()));
  container.registerSingleton((container) => ToppingsBloc()..add(ToppingsEvent()));
  container.registerSingleton((container) => SideOptionsBloc()..add(SideOptionsEvent()));
}