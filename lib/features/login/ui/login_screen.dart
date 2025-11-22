import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/utils/spacing.dart';
import 'package:hungry/features/login/ui/widget/email_and_password_input_and_login_button.dart';
import 'package:hungry/features/login/ui/widget/hungry_and_welcome_back_text.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          children: [
            verticalSpace(140),
            HungryAndWelcomeBackText(),
            verticalSpace(50),
            EmailAndPasswordInputAndLoginButton(),
          ],
        ),
      ),
    );
  }
}
