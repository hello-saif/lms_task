
// // import 'package:flutter/material.dart';
// // import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import 'package:flutter_svg/svg.dart';
// // import 'package:get/get.dart';
// // import 'package:saschahoop_app/constants/text_font_style.dart';
// // import 'package:saschahoop_app/gen/assets.gen.dart';
// // import 'package:saschahoop_app/gen/colors.gen.dart';
// // import 'package:saschahoop_app/helpers/navigation_service.dart';
// // import 'package:saschahoop_app/helpers/ui_helpers.dart';

// // class CustomBackButton extends StatelessWidget {
// //   const CustomBackButton({
// //     super.key,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return GestureDetector(
// //       onTap: () {
// //         NavigationService.goBack;
// //       },
// //       child: Container(
// //         padding: EdgeInsets.all(8.sp),
// //         decoration: BoxDecoration(
// //           color: AppColors.textFieldBackgroundColor,
// //           borderRadius: BorderRadius.circular(12.r)
// //         ),
// //         child: Row(
// //           mainAxisSize: MainAxisSize.min,
// //           mainAxisAlignment: MainAxisAlignment.start,
// //           children: [
// //             SvgPicture.asset(Assets.icon.back.path),
// //             UIHelper.horizontalSpace(5.w),
// //             Text('Back'.tr, style: TextFontStyle.headlineInter50012,)
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }


// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:gotbrims121/gen/assets.gen.dart';
// import 'package:gotbrims121/gen/colors.gen.dart';
// import 'package:gotbrims121/helpers/navigation_service.dart';


// class CustomBackButton extends StatelessWidget {
//   const CustomBackButton({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         NavigationService.goBack;
//       },
//       child: Container(
//         decoration: const BoxDecoration(
//           color: AppColors.backArrow,
//           shape: BoxShape.circle,
//         ),
//         child: Padding(
//           padding: EdgeInsets.all(17.sp),
//           child: SvgPicture.asset(Assets.icon.backArrow.path),
//         ),
//       ),
//     );
//   }
// }