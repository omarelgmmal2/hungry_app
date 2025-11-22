part of 'products_bloc.dart';


@immutable
class ProductsStates {}

class GetProductsLoadingState extends ProductsStates {}

class GetProductsSuccessState extends ProductsStates {
  final List<ProductsModel> list;

  GetProductsSuccessState({required this.list});
}

class GetProductsFailedState extends ProductsStates {
  final String msg;

  GetProductsFailedState({required this.msg});
}

