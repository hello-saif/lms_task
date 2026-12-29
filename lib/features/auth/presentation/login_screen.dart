import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ims_task/common_widget/custom_button.dart';
import 'package:ims_task/assets_helper/app_colors.dart';
import 'package:get/get.dart';
import 'package:ims_task/constants/app_constants.dart';
import 'package:ims_task/constants/text_font_style.dart';
import 'package:ims_task/features/auth/presentation/widget/auth_field.dart';
import 'package:ims_task/features/auth/presentation/widget/auth_layout.dart';
import 'package:ims_task/helpers/all_routes.dart';
import 'package:ims_task/helpers/di.dart';
import 'package:ims_task/helpers/navigation_service.dart';
import 'package:ims_task/helpers/toast.dart';
import 'package:ims_task/helpers/ui_helpers.dart';
import 'package:ims_task/networks/api_acess.dart';
import 'auth_validators.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  bool isLoading = false;
  Future<void> loginMethod() async {
    try {
      if (_formKey.currentState!.validate()) {
        setState(() {
          isLoading = true;
        });
        await loginRxObj
            .loginRx(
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
                NavigationService.navigateTo(Routes.navigationBar);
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
      ToastUtil.showShortToast(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      formKey: _formKey,
      showBack: false,
      title: 'Welcome Back',
      subtitle: 'Login to continue',
      children: [
        AuthField(
          label: 'Email',
          hint: 'Enter your email',
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          validator: AuthValidators.email,
        ),
        AuthField(
          label: 'Password',
          hint: 'Enter your password',
          controller: _password,
          isPassword: true,
          inputAction: TextInputAction.done,
          validator: AuthValidators.password,
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () =>
                NavigationService.navigateTo(Routes.forgotPasswordScreen),
            child: Text('Forgot Password?'.tr, style: TextFontStyle.authLink),
          ),
        ),
        UIHelper.verticalSpace(16.h),
        CustomButton(
          text: 'Login',
          bgColor: AppColors.primaryColor,
          borderColor: AppColors.primaryColor,
          onTap: loginMethod,
          isLoading: isLoading,
        ),
        UIHelper.verticalSpace(20.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Don\'t have an account?'.tr,
              style: TextFontStyle.authSubtitle,
            ),
            TextButton(
              onPressed: () =>
                  NavigationService.navigateTo(Routes.registerScreen),
              child: Text('Register'.tr, style: TextFontStyle.authLink),
            ),
          ],
        ),
      ],
    );
  }
}
