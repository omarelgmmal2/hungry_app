part of 'remove_cart_bloc.dart';

@immutable
class RemoveCartStates {}

class RemoveCartLoadingState extends RemoveCartStates {}

class RemoveCartSuccessState extends RemoveCartStates {}

class RemoveCartFailedState extends RemoveCartStates {
  final String msg;

  RemoveCartFailedState({required this.msg});
}
