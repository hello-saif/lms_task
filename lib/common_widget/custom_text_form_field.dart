// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gotbrims121/constants/text_font_style.dart';
// import 'package:gotbrims121/gen/colors.gen.dart';

// class CustomTextFormField extends StatefulWidget {
//   final TextEditingController? controller;
//   final String? labelText;
//   final String? hintText;
//   final TextStyle? labelStyle;
//   final TextStyle? hintStyle;
//   final TextStyle? textInputStyle;
//   final Widget? prefixIcon;
//   final Widget? suffixIcon;
//   final VoidCallback? onSuffixIconTap;
//   final EdgeInsetsGeometry? contentPadding;
//   final bool readOnly;
//   final int? maxLength;
//   final int? maxline;
//   final int? minLines;
//   final TextInputAction? textInputAction;
//   final TextInputType? keyboardType;
//   final bool obscureText;
//   final Function(String)? onChanged;
//   final FormFieldValidator<String>? validator;
//   final Function(String)? onFieldSubmitted;
//   final VoidCallback? onTap;
//   final TextAlign? textAlign;
//   final Color? borderColor;
//   final Color? focusBorderColor;
//   final double borderRadius;
//   final double? borderWidth;

//   /// fill colors
//   final Color? normalFillColor;
//   final Color? focusedFillColor;

//   const CustomTextFormField({
//     super.key,
//     this.controller,
//     this.labelText,
//     this.hintText,
//     this.labelStyle,
//     this.hintStyle,
//     this.textInputStyle,
//     this.prefixIcon,
//     this.suffixIcon,
//     this.onSuffixIconTap,
//     this.contentPadding,
//     this.readOnly = false,
//     this.maxLength,
//     this.maxline = 1,
//     this.minLines,
//     this.textInputAction,
//     this.keyboardType,
//     this.obscureText = false,
//     this.onChanged,
//     this.validator,
//     this.onFieldSubmitted,
//     this.onTap,
//     this.textAlign,
//     this.borderColor,
//     this.focusBorderColor,
//     this.borderRadius = 12,
//     this.borderWidth,
//     this.normalFillColor = Colors.white,
//     this.focusedFillColor = const Color(0xFFEAF4FF),
//   });

//   @override
//   State<CustomTextFormField> createState() => _CustomTextFormFieldState();
// }

// class _CustomTextFormFieldState extends State<CustomTextFormField> {
//   late FocusNode _internalFocusNode;

//   @override
//   void initState() {
//     super.initState();
//     _internalFocusNode = FocusNode();
//     _internalFocusNode.addListener(() {
//       setState(() {});
//     });
//   }

//   @override
//   void dispose() {
//     _internalFocusNode.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     bool isFocused = _internalFocusNode.hasFocus;

//     return TextFormField(
//       onTap: widget.onTap,
//       style: widget.textInputStyle ??
//           TextFontStyle.headlinePoppins50016.copyWith(
//             color: AppColors.mainColor,
//           ),
//       maxLength: widget.maxLength,
//       buildCounter: (_, {required currentLength, required isFocused, maxLength}) => null,
//       textInputAction: widget.textInputAction,
//       textAlign: widget.textAlign ?? TextAlign.start,
//       readOnly: widget.readOnly,
//       maxLines: widget.maxline,
//       minLines: widget.minLines,
//       focusNode: _internalFocusNode,
//       onFieldSubmitted: widget.onFieldSubmitted,
//       controller: widget.controller,
//       keyboardType: widget.keyboardType,
//       obscureText: widget.obscureText,
//       onChanged: widget.onChanged,
//       validator: widget.validator,
//       decoration: InputDecoration(
//         filled: true,
//         fillColor: isFocused ? widget.focusedFillColor : widget.normalFillColor,
//         labelText: widget.labelText,
//         hintText: widget.hintText,
//         labelStyle: widget.labelStyle ??
//             TextFontStyle.headlinePoppins50016.copyWith(
//               color: AppColors.mainColor,
//             ),
//         hintStyle: widget.hintStyle ??
//             TextFontStyle.headlinePoppins50016.copyWith(
//               color: AppColors.mainColor,
//             ),
//         prefixIcon: widget.prefixIcon != null
//             ? Padding(
//                 padding: EdgeInsets.all(8.sp),
//                 child: Container(
//                   padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 8.h),
//                   child: widget.prefixIcon,
//                 ),
//               )
//             : null,
//         suffixIcon: widget.suffixIcon != null
//             ? GestureDetector(
//                 onTap: widget.onSuffixIconTap,
//                 child: Padding(
//                   padding: EdgeInsets.all(16.sp),
//                   child: widget.suffixIcon,
//                 ),
//               )
//             : null,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(widget.borderRadius),
//           borderSide: BorderSide(
//             color: widget.borderColor ?? Colors.transparent,
//             width: widget.borderWidth ?? 1.0,
//           ),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(widget.borderRadius),
//           borderSide: BorderSide(
//             color: widget.focusBorderColor ?? AppColors.mainColor,
//             width: widget.borderWidth ?? 1.5,
//           ),
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(widget.borderRadius),
//           borderSide: BorderSide(
//             color: widget.borderColor ?? Colors.transparent,
//             width: widget.borderWidth ?? 1.0,
//           ),
//         ),
//         contentPadding: widget.contentPadding ??
//             EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
//       ),
//     );
//   }
// }
