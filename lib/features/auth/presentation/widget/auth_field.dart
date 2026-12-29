import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ims_task/assets_helper/app_colors.dart';
import 'package:ims_task/common_widget/custom_text_field.dart';
import 'package:ims_task/constants/text_font_style.dart';
import 'package:ims_task/helpers/ui_helpers.dart';

/// Label + CustomTextField.
class AuthField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final String? Function(String?) validator;
  final bool isPassword;
  final TextInputType? keyboardType;
  final TextInputAction inputAction;

  const AuthField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    required this.validator,
    this.isPassword = false,
    this.keyboardType,
    this.inputAction = TextInputAction.next,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.tr, style: TextFontStyle.authLabel),
          UIHelper.verticalSpace(8.h),
          CustomTextField(
            controller: controller,
            hintText: hint.tr,
            validator: validator,
            isPassword: isPassword,
            keyboardType: keyboardType,
            inputAction: inputAction,
            style: TextFontStyle.authInput,
            hintStyle: TextFontStyle.authHint,
            borderColor: AppColors.primaryColor,
            contentPadding:
                EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          ),
        ],
      ),
    );
  }
}
