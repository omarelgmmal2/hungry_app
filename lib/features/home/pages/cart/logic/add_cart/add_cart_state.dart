part of 'add_cart_bloc.dart';

@immutable
class AddCartStates {}

class AddCartLoadingState extends AddCartStates {}

class AddCartSuccessState extends AddCartStates {}

class AddCartFailedState extends AddCartStates {
  final String msg;

  AddCartFailedState({required this.msg});
}
