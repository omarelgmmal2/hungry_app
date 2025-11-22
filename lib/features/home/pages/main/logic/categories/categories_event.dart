part of 'categories_bloc.dart';

@immutable
class CategoriesEvents {}
class CategoriesEvent extends CategoriesEvents {}
class GetProductsByCategoryEvent extends CategoriesEvents {
  final int categoryId;
  GetProductsByCategoryEvent({required this.categoryId});
}
