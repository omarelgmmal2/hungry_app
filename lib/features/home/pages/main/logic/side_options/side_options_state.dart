part of 'side_options_bloc.dart';

@immutable
class SideOptionsStates {}

class GetSideOptionsLoadingState extends SideOptionsStates {}

class GetSideOptionsSuccessState extends SideOptionsStates {
  final List<SideOptionsModel> list;

  GetSideOptionsSuccessState({required this.list});
}

class GetSideOptionsFailedState extends SideOptionsStates {
  final String msg;

  GetSideOptionsFailedState({required this.msg});
}
