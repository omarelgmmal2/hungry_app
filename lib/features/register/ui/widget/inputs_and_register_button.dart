import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/logic/helper_methods.dart';
import 'package:hungry/features/login/ui/login_screen.dart';
import 'package:hungry/features/register/logic/register_bloc.dart';
import 'package:kiwi/kiwi.dart';
import '../../../../core/design/app_button.dart';
import '../../../../core/design/app_input.dart';
import '../../../../core/regex/app_regex.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/spacing.dart';
import '../../../../core/utils/text_style_theme.dart';

class InputsAndRegisterButton extends StatefulWidget {
  const InputsAndRegisterButton({super.key});

  @override
  State<InputsAndRegisterButton> createState() => _InputsAndRegisterButtonState();
}

class _InputsAndRegisterButtonState extends State<InputsAndRegisterButton> {
  
  final bloc = KiwiContainer().resolve<RegisterBloc>();

  @override
  void dispose() {
    bloc.emailController.dispose();
    bloc.passwordController.dispose();
    bloc.nameController.dispose();
    bloc.phoneController.dispose();
    bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 35.h),
      width: double.infinity.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        color: Color(0xffC6D2CF),
      ),
      child: Form(
        key: bloc.formKey,
        child: Column(
          children: [
            AppInput(
              hintText: "Name",
              keyboardType: TextInputType.name,
              controller: bloc.nameController,
              focusNode: bloc.nameFocusNode,
              onFieldSubmitted: (p0) {
                FocusScope.of(
                  context,
                ).requestFocus(bloc.emailFocusNode);
              },
              validator: (value) {
                if (value == null ||
                    value.isEmpty ||
                    !AppRegex.isUserNameValid(value)) {
                  return "Please enter a valid name";
                }
                return null;
              },
              paddingBottom: 8.h,
              textInputAction: TextInputAction.next,
            ),
            AppInput(
              hintText: "Email Address",
              keyboardType: TextInputType.emailAddress,
              controller: bloc.emailController,
              focusNode: bloc.emailFocusNode,
              onFieldSubmitted: (p0) {
                FocusScope.of(
                  context,
                ).requestFocus(bloc.phoneFocusNode);
              },
              validator: (value) {
                if (value == null ||
                    !value.contains("@gmail.com") ||
                    value.isEmpty ||
                    !AppRegex.isEmailValid(value)) {
                  return "Please enter a valid email";
                }
                return null;
              },
              paddingBottom: 8.h,
              textInputAction: TextInputAction.next,
            ),
            AppInput(
              hintText: "Phone",
              keyboardType: TextInputType.phone,
              controller: bloc.phoneController,
              focusNode: bloc.phoneFocusNode,
              onFieldSubmitted: (p0) {
                FocusScope.of(
                  context,
                ).requestFocus(bloc.passwordFocusNode);
              },
              validator: (value) {
                if (value == null ||
                    value.length < 11 ||
                    value.isEmpty ||
                    !AppRegex.isPhoneNumberValid(value)) {
                  return "Please enter a valid phone";
                }
                return null;
              },
              paddingBottom: 8.h,
              textInputAction: TextInputAction.next,
            ),
            AppInput(
              hintText: "Password",
              controller: bloc.passwordController,
              focusNode: bloc.passwordFocusNode,
              isPassword: true,
              validator: (value) {
                if (value == null ||
                    value.length < 7 ||
                    value.isEmpty ||
                    !AppRegex.isPasswordValid(value)) {
                  return "Please enter a valid password";
                }
                return null;
              },
              keyboardType: TextInputType.visiblePassword,
              textInputAction: TextInputAction.done,
              paddingBottom: 16.h,
            ),
            BlocBuilder(
              bloc: bloc,
              builder: (context, state) {
                return AppButton(
                  isLoading: state is RegisterLoadingState,
                  text: "Register",
                  textStyle: TextStyleTheme.textStyle13Medium.copyWith(
                    color: AppColor.white,
                  ),
                  onPressed: () {
                    bloc.add(RegisterEvent());
                  },
                );
              },
            ),
            verticalSpace(16),
            AppButton(
              text: "Go To Login ?",
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.white,
              ),
              textStyle: TextStyleTheme.textStyle13Medium,
              onPressed: () {
                navigateTo(toPage: LoginScreen());
              },
            ),
          ],
        ),
      ),
    );
  }
}
