part of 'cart_bloc.dart';

@immutable
class CartStates {}

class GetCartLoadingState extends CartStates {}

class GetCartSuccessState extends CartStates {
  final List<CartModel> list;

  GetCartSuccessState({required this.list});
}

class GetCartFailedState extends CartStates {
  final String msg;

  GetCartFailedState({required this.msg});
}
