import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ims_task/assets_helper/app_colors.dart';
import 'package:ims_task/constants/text_font_style.dart';
import 'package:ims_task/helpers/ui_helpers.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Center(
                child: Container(
                  padding: EdgeInsets.all(32.r),
                  decoration: const BoxDecoration(
                    gradient: AppColors.mealGradient,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.school_rounded,
                    size: 72.r,
                    color: Colors.white,
                  ),
                ),
              ),
              UIHelper.verticalSpace(40.h),
              Text(
                'Learn Anytime, Anywhere'.tr,
                textAlign: TextAlign.center,
                style: TextFontStyle.authTitle,
              ),
              UIHelper.verticalSpace(12.h),
              Text(
                'Watch lessons, track your progress and resume where you left off'
                    .tr,
                textAlign: TextAlign.center,
                style: TextFontStyle.authSubtitle,
              ),
              const Spacer(),
           
            ],
          ),
        ),
      ),
    );
  }
}
