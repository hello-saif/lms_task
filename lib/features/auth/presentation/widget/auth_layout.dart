import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ims_task/constants/text_font_style.dart';
import 'package:ims_task/helpers/navigation_service.dart';
import 'package:ims_task/helpers/ui_helpers.dart';

/// Common layout for all auth screens.
class AuthLayout extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool showBack;
  final GlobalKey<FormState>? formKey;
  final List<Widget> children;

  const AuthLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.children,
    this.formKey,
    this.showBack = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (showBack)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () => NavigationService.goBack,
                      icon: const Icon(Icons.arrow_back_ios_new,
                          color: Colors.white),
                    ),
                  ),
                UIHelper.verticalSpace(32.h),
                Text(title.tr, style: TextFontStyle.authTitle),
                UIHelper.verticalSpace(8.h),
                Text(subtitle.tr, style: TextFontStyle.authSubtitle),
                UIHelper.verticalSpace(32.h),
                ...children,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
