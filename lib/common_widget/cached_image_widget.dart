// // ignore_for_file: must_be_immutable
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class CachedImageWidget extends StatelessWidget {
//   String url;
//   double? width;
//   double? height;
//   final double? borderRadius;

//   CachedImageWidget(
//       {super.key,
//       required this.url,
//       this.width,
//       this.height,
//       this.borderRadius});
//   @override
//   Widget build(BuildContext context) {
//     return ClipOval(
//       child: CachedNetworkImage(
//         imageUrl: url,
//         width: width ?? 110.w,
//         height: height ?? 110.w,
//         fit: BoxFit.cover,
//         placeholder: (context, url) => Container(
//           color: AppColors.primaryColor,
//           child: const Icon(
//             Icons.person,
//             color: AppColors.cFFFFFF,
//           ),
//         ),
//         errorWidget: (context, url, error) => Image.asset(
//           AppImages.dummy,
//           fit: BoxFit.cover,
//         ),
//       ),
//     );
//   }
// }
