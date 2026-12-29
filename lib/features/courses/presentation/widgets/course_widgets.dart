import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ims_task/assets_helper/app_colors.dart';
import 'package:ims_task/common_widget/custom_button.dart';
import 'package:ims_task/constants/text_font_style.dart';
import 'package:ims_task/helpers/ui_helpers.dart';
import 'package:ims_task/networks/endpoints.dart';

class CourseThumbnail extends StatelessWidget {
  final String? path;

  const CourseThumbnail({super.key, this.path});

  @override
  Widget build(BuildContext context) {
    const fallback = ColoredBox(
      color: AppColors.primaryLight,
      child: Icon(Icons.school, size: 48, color: AppColors.primaryColor),
    );
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: (path == null || path!.isEmpty)
          ? fallback
          : Image.network(
              Uri.parse(url).resolve(path!).toString(),
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => fallback,
            ),
    );
  }
}

class ErrorRetry extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorRetry({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message.tr,
                textAlign: TextAlign.center, style: TextFontStyle.authSubtitle),
            UIHelper.verticalSpace(16.h),
            SizedBox(
              width: 160.w,
              child: CustomButton(
                text: 'Retry',
                bgColor: AppColors.primaryColor,
                borderColor: AppColors.primaryColor,
                onTap: onRetry,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
