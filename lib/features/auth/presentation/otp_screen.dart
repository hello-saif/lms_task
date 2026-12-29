import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ims_task/common_widget/custom_button.dart';
import 'package:ims_task/assets_helper/app_colors.dart';
import 'package:ims_task/common_widget/pinput_field.dart';
import 'package:ims_task/constants/text_font_style.dart';
import 'package:ims_task/features/auth/presentation/widget/auth_layout.dart';
import 'package:ims_task/helpers/all_routes.dart';
import 'package:ims_task/helpers/navigation_service.dart';
import 'package:ims_task/helpers/ui_helpers.dart';
import 'package:ims_task/helpers/toast.dart';

class OtpScreen extends StatefulWidget {
  final String email;

  const OtpScreen({super.key, required this.email});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _otp = TextEditingController();

  @override
  void dispose() {
    _otp.dispose();
    super.dispose();
  }

  void _submit() {
    if (_otp.text.length != 6) {
      ToastUtil.showShortToast('Enter the 6 digit code');
      return;
    }
    NavigationService.navigateTo(Routes.resetPasswordScreen);
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Verify Code',
      subtitle: 'Enter the 4 digit code sent to your email',
      children: [
        Text(
          widget.email,
          textAlign: TextAlign.center,
          style: TextFontStyle.authLabel,
        ),
        UIHelper.verticalSpace(20.h),
        Center(
          child: Padding(
            padding: EdgeInsets.all(12.r),
            child: PinputField(controller: _otp),
          ),
        ),
        UIHelper.verticalSpace(32.h),
        CustomButton(
          text: 'Verify',
          bgColor: AppColors.primaryColor,
          borderColor: AppColors.primaryColor,
          onTap: _submit,
        ),
      ],
    );
  }
}
