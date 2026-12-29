import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ims_task/common_widget/custom_button.dart';
import 'package:ims_task/assets_helper/app_colors.dart';
import 'package:ims_task/features/auth/presentation/widget/auth_field.dart';
import 'package:ims_task/features/auth/presentation/widget/auth_layout.dart';
import 'package:ims_task/helpers/all_routes.dart';
import 'package:ims_task/helpers/navigation_service.dart';
import 'package:ims_task/helpers/ui_helpers.dart';
import 'package:ims_task/helpers/toast.dart';
import 'auth_validators.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    // TODO: reset password API
    ToastUtil.showShortToast('Password reset successful');
    NavigationService.navigateToReplacementUntil(Routes.loginScreen);
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      formKey: _formKey,
      title: 'New Password',
      subtitle: 'Set a new password for your account',
      children: [
        AuthField(
          label: 'New Password',
          hint: 'Enter new password',
          controller: _password,
          isPassword: true,
          validator: AuthValidators.password,
        ),
        AuthField(
          label: 'Confirm Password',
          hint: 'Re-enter password',
          controller: _confirm,
          isPassword: true,
          inputAction: TextInputAction.done,
          validator: (v) => AuthValidators.confirm(v, _password.text),
        ),
        UIHelper.verticalSpace(8.h),
        CustomButton(
          text: 'Reset Password',
          bgColor: AppColors.primaryColor,
          borderColor: AppColors.primaryColor,
          onTap: _submit,
        ),
      ],
    );
  }
}
