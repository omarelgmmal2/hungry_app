part of 'toppings_bloc.dart';

@immutable
class ToppingsStates {}

class GetToppingsLoadingState extends ToppingsStates {}

class GetToppingsSuccessState extends ToppingsStates {
  final List<ToppingsModel> list;

  GetToppingsSuccessState({required this.list});
}

class GetToppingsFailedState extends ToppingsStates {
  final String msg;

  GetToppingsFailedState({required this.msg});
}
