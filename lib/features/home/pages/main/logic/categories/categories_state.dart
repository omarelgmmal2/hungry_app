part of 'categories_bloc.dart';

@immutable
class CategoriesStates {}

class GetCategoriesLoadingState extends CategoriesStates {}

class GetCategoriesSuccessState extends CategoriesStates {
  final List<CategoriesModel> list;

  GetCategoriesSuccessState({required this.list});
}

class GetCategoriesFailedState extends CategoriesStates {
  final String msg;

  GetCategoriesFailedState({required this.msg});
}

class GetProductsByCategorySuccessState extends CategoriesStates {
  final List<ProductsModel> products;
  GetProductsByCategorySuccessState({required this.products});
}
