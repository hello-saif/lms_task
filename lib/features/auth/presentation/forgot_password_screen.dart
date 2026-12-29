import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ims_task/common_widget/custom_button.dart';
import 'package:ims_task/assets_helper/app_colors.dart';
import 'package:ims_task/features/auth/presentation/widget/auth_field.dart';
import 'package:ims_task/features/auth/presentation/widget/auth_layout.dart';
import 'package:ims_task/helpers/all_routes.dart';
import 'package:ims_task/helpers/navigation_service.dart';
import 'package:ims_task/helpers/toast.dart';
import 'package:ims_task/helpers/ui_helpers.dart';
import 'package:ims_task/networks/api_acess.dart';
import 'auth_validators.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();

  bool isLoading = false;

  Future<bool> forgotEmailMethod() async {
    try {
      if (_formKey.currentState!.validate()) {
        setState(() {
          isLoading = true;
        });
        await forgotEmailRxObj.forgotEmailRx(email: _email.text).then((value) {
          if (value) {
            setState(() {
              isLoading = false;
            });
            FocusScope.of(context).unfocus();
            NavigationService.navigateToWithArgs(Routes.otpScreen, {
              'email': _email.text.trim(),
            });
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
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      formKey: _formKey,
      title: 'Forgot Password',
      subtitle: 'Enter your email to get a verification code',
      children: [
        AuthField(
          label: 'Email',
          hint: 'Enter your email',
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          inputAction: TextInputAction.done,
          validator: AuthValidators.email,
        ),
        UIHelper.verticalSpace(8.h),
        CustomButton(
          text: 'Send Code',
          bgColor: AppColors.primaryColor,
          borderColor: AppColors.primaryColor,
          onTap: forgotEmailMethod,
          isLoading: isLoading,
        ),
      ],
    );
  }
}
