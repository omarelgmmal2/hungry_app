import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:hungry/core/logic/cache_constants.dart';
import 'package:hungry/core/logic/helper_methods.dart';
import 'package:hungry/features/login/ui/login_screen.dart';
import 'package:meta/meta.dart';
import '../../../core/logic/dio_helper.dart';
part 'register_event.dart';
part 'register_state.dart';

class RegisterBloc extends Bloc<RegisterEvents, RegisterStates> {
  RegisterBloc() : super(RegisterStates()) {
    on<RegisterEvent>(_register);
  }

  final formKey = GlobalKey<FormState>();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();
  final nameFocusNode = FocusNode();
  final emailFocusNode = FocusNode();

  void _register(RegisterEvent event, Emitter<RegisterStates> emit) async {
    if (formKey.currentState!.validate()) {
      emit(RegisterLoadingState());
      final response = await DioHelper().sendData(
        endPoint: CacheConstants.registerEndPoint,
        data: {
          "name": nameController.text,
          "email": emailController.text,
          "phone": phoneController.text,
          "password": passwordController.text,
        },
      );
      if (response.isSuccess) {
        showMsg(response.message);
        emit(RegisterSuccessState());
        navigateTo(toPage: LoginScreen());
      } else {
        showMsg(response.message,isError: true);
        emit(RegisterFailureState());
      }
    }
  }
}
