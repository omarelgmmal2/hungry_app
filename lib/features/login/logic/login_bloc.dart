import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:hungry/features/home/ui/home_screen.dart';
import 'package:meta/meta.dart';
import '../../../core/logic/cache_constants.dart';
import '../../../core/logic/cache_helper.dart';
import '../../../core/logic/dio_helper.dart';
import '../../../core/logic/helper_methods.dart';
import '../models/login_model.dart';
part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvents, LoginStates> {
  LoginBloc() : super(LoginStates()) {
    on<LoginEvent>(_login);
  }

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final emailFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();

  void _login(LoginEvent event, Emitter<LoginStates> emit) async {
    if (formKey.currentState!.validate()) {
      emit(LoginLoadingState());
      final response = await DioHelper().sendData(
        endPoint: CacheConstants.loginEndPoint,
        data: {
          "email": emailController.text,
          "password": passwordController.text,
        },
      );
      if (response.isSuccess) {
        final model = UserData.fromJson(response.response!.data);
        await CacheHelper().setSecureData(key: "token", value: model.model.token);
        showMsg(response.message);
        emit(LoginSuccessState());
        navigateTo(toPage: const HomeScreen(), isRemove: true);
      } else {
        showMsg(response.message, isError: true);
        emit(LoginFailerState());
      }
    }
  }
}
