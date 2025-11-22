import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/features/register/ui/widget/hungry_welcome_food_app_text.dart';
import 'package:hungry/features/register/ui/widget/inputs_and_register_button.dart';
import '../../../core/utils/spacing.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          children: [
            verticalSpace(140),
            HungryWelcomeFoodAppText(),
            verticalSpace(50),
            InputsAndRegisterButton(),
          ],
        ),
      ),
    );
  }
}
