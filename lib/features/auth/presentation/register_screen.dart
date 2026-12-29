import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ims_task/common_widget/custom_button.dart';
import 'package:ims_task/assets_helper/app_colors.dart';
import 'package:ims_task/constants/app_constants.dart';
import 'package:ims_task/features/auth/presentation/widget/auth_field.dart';
import 'package:ims_task/features/auth/presentation/widget/auth_layout.dart';
import 'package:get/get.dart';
import 'package:ims_task/constants/text_font_style.dart';
import 'package:ims_task/helpers/all_routes.dart';
import 'package:ims_task/helpers/di.dart';
import 'package:ims_task/helpers/navigation_service.dart';
import 'package:ims_task/helpers/toast.dart';
import 'package:ims_task/helpers/ui_helpers.dart';
import 'package:ims_task/networks/api_acess.dart';
import 'auth_validators.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  bool isLoading = false;

  Future<bool> registerMethod() async {
    try {
      if (_formKey.currentState!.validate()) {
        setState(() {
          isLoading = true;
        });
        await registerRxObj
            .registerRx(
              name: _name.text,
              email: _email.text,
              password: _password.text,
              deviceName: appData.read(kKeyDeviceID).toString(),
            )
            .then((value) {
              if (value) {
                setState(() {
                  isLoading = false;
                });
                FocusScope.of(context).unfocus();
                NavigationService.navigateTo(Routes.loginScreen);
              } else {
                setState(() {
                  isLoading = false;
                });
              }
            });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ToastUtil.showShortToast("An error occurred. Please try again.");
    }
    return true;
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      formKey: _formKey,
      title: 'Create Account',
      subtitle: 'Register to get started',
      children: [
        AuthField(
          label: 'Full Name',
          hint: 'Enter your name',
          controller: _name,
          validator: AuthValidators.name,
        ),
        AuthField(
          label: 'Email',
          hint: 'Enter your email',
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          validator: AuthValidators.email,
        ),
        AuthField(
          label: 'Password',
          hint: 'Create a password',
          controller: _password,
          isPassword: true,
          validator: AuthValidators.password,
        ),

        UIHelper.verticalSpace(8.h),
        CustomButton(
          text: 'Register',
          bgColor: AppColors.primaryColor,
          borderColor: AppColors.primaryColor,
          onTap: registerMethod,
          isLoading: isLoading,
        ),
        UIHelper.verticalSpace(20.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Already have an account?'.tr,
              style: TextFontStyle.authSubtitle,
            ),
            TextButton(
              onPressed: () => NavigationService.goBack,
              child: Text('Login'.tr, style: TextFontStyle.authLink),
            ),
          ],
        ),
      ],
    );
  }
}
