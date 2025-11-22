import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/features/home/ui/home_screen.dart';
import 'package:hungry/features/register/ui/register_screen.dart';
import 'package:kiwi/kiwi.dart';
import '../../../../core/design/app_button.dart';
import '../../../../core/design/app_input.dart';
import '../../../../core/logic/helper_methods.dart';
import '../../../../core/regex/app_regex.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/spacing.dart';
import '../../../../core/utils/text_style_theme.dart';
import '../../logic/login_bloc.dart';

class EmailAndPasswordInputAndLoginButton extends StatefulWidget {
  const EmailAndPasswordInputAndLoginButton({super.key});

  @override
  State<EmailAndPasswordInputAndLoginButton> createState() => _EmailAndPasswordInputAndLoginButtonState();
}

class _EmailAndPasswordInputAndLoginButtonState extends State<EmailAndPasswordInputAndLoginButton> {
  
  final bloc = KiwiContainer().resolve<LoginBloc>();

  @override
  void dispose() {
    bloc.emailController.dispose();
    bloc.passwordController.dispose();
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
              hintText: "Email Address",
              keyboardType: TextInputType.emailAddress,
              controller: bloc.emailController,
              focusNode: bloc.emailFocusNode,
              onFieldSubmitted: (p0) {
                FocusScope.of(
                  context,
                ).requestFocus(bloc.passwordFocusNode);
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
                  isLoading: state is LoginLoadingState,
                  text: "Login",
                  textStyle: TextStyleTheme.textStyle13Medium.copyWith(
                    color: AppColor.white,
                  ),
                  onPressed: () {
                    bloc.add(LoginEvent());
                  },
                );
              },
            ),
            verticalSpace(16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppButton(
                  text: "Register",
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(160.w, 50.h),
                    backgroundColor: AppColor.white,
                  ),
                  textStyle: TextStyleTheme.textStyle13Medium,
                  onPressed: () {
                    navigateTo(toPage: RegisterScreen());
                  },
                ),
                AppButton(
                  text: "Guest",
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(160.w, 50.h),
                    backgroundColor: AppColor.white,
                  ),
                  textStyle: TextStyleTheme.textStyle13Medium,
                  onPressed: () {
                    navigateTo(toPage: HomeScreen());
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}