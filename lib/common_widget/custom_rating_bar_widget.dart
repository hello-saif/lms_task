// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:saschahoop_app/constants/text_font_style.dart';
// import 'package:saschahoop_app/helpers/ui_helpers.dart';

// class CustomRatingBarWidget extends StatelessWidget {
//   final String ratingTitle;
//   final String effortTitle;
//   final String timeTitle;
//   final Widget onTasteRating;
//   final Widget onEffortRating;
//   final Widget onTimeRating;
//   const CustomRatingBarWidget({
//     super.key,
//     required this.ratingTitle,
//     required this.effortTitle,
//     required this.timeTitle,
//     required this.onTasteRating,
//     required this.onEffortRating,
//     required this.onTimeRating,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               ratingTitle,
//               style: TextFontStyle.headlineInterFood40016,
//             ),
//            onTasteRating,
//           ],
//         ),
//         UIHelper.verticalSpace(5.h),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               effortTitle,
//               style: TextFontStyle.headlineInterFood40016,
//             ),
//           onEffortRating,
//           ],
//         ),
//         UIHelper.verticalSpace(5.h),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               timeTitle,
//               style: TextFontStyle.headlineInterFood40016,
//             ),
//           onTimeRating,
//           ],
//         ),
//       ],
//     );
//   }
// }
