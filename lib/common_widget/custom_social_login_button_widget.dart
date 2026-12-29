// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:gotbrims121/constants/text_font_style.dart';
// import 'package:gotbrims121/gen/assets.gen.dart';
// import 'package:gotbrims121/gen/colors.gen.dart';
// import 'package:gotbrims121/helpers/ui_helpers.dart';

// class CustomSocialLoginButtonWidget extends StatelessWidget {
//   final String title;
//   final VoidCallback onTap;

//   const CustomSocialLoginButtonWidget({
//     super.key,
//     required this.title,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: EdgeInsets.symmetric(vertical: 16.h),
//         decoration: BoxDecoration(
//           color: AppColors.fillColor,
//           borderRadius: BorderRadius.circular(100.r),
//           border: Border.all(color: AppColors.mainColor),
//         ),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             SvgPicture.asset(Assets.icon.google.path),
//             UIHelper.horizontalSpace(10.w),
//             Text(
//               title,
//               style: TextFontStyle.headlinePoppins50014,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
