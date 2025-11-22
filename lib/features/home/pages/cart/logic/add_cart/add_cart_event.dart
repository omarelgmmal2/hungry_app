part of 'add_cart_bloc.dart';

@immutable
class AddCartEvents {}
class AddCartEvent extends AddCartEvents {
  final AddCartModel model;

  AddCartEvent({required this.model});
}
