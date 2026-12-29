// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gotbrims121/constants/text_font_style.dart';
// import 'package:gotbrims121/helpers/navigation_service.dart';


// class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
//   final String title;
//   final Widget? leadingIcon;
//   final Widget? actionIcon;
//   final VoidCallback? actionOnTap;

//   const CustomAppBar({
//     super.key,
//     required this.title,
//     this.leadingIcon,
//     this.actionIcon,
//     this.actionOnTap, 
//   });

//   @override
//   Widget build(BuildContext context) {

//     return AppBar(
      
//       elevation: 0,
//       automaticallyImplyLeading: false,
//       centerTitle: true,
      
//       backgroundColor: Colors.transparent,
//       leading: leadingIcon != null
//           ? GestureDetector(
//               onTap: () {
//                 NavigationService.goBack;
//               },
//               child: Padding(
//                 padding:  EdgeInsets.all(5.sp),
//                 child: leadingIcon,
//               ),
//             )
//           : null,
//       title: Text(
//         title,
//         style: TextFontStyle.headlinePoppins50018,
//       ),
//       actions: actionIcon != null
//           ? [
//               Padding(
//                 padding: EdgeInsets.only(right: 10.w,),
//                 child: GestureDetector(
//                   onTap: actionOnTap,
//                   child: actionIcon,
//                 ),
//               )
//             ]
//           : null,
//       // bottom: PreferredSize(
//       //   preferredSize: const Size.fromHeight(0.5),
//       //   child: UIHelper.customDivider(color: AppColors.blueGrey),
//       // ),
//     );
//   }

//   @override
//   Size get preferredSize => const Size.fromHeight(kToolbarHeight * 0.6);
// }
