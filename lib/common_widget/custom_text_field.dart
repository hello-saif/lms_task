import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final String? Function(String?)? validator;
  final bool isPassword;
  final String? suffixIcon;
  final String? prefixIcon;
  final TextInputType? keyboardType;
  final TextInputAction? inputAction;
  final bool readOnly;
  final VoidCallback? onTap;
  final TextStyle? hintStyle;
  final TextStyle? style;
  final double? borderRadius;
  final Color? borderColor;
  final Color? fillColor;
  final int? maxlines;
  final void Function(String)? onSubmitted;
  final Function(String)? onChanged;
  final VoidCallback? suffixIconOnTap;
  final EdgeInsetsGeometry? contentPadding;
  final FocusNode? focusNode;
  const CustomTextField(
      {super.key,
      required this.controller,
      required this.hintText,
      this.validator,
      this.isPassword = false,
      this.keyboardType,
      this.suffixIcon,
      this.readOnly = false,
      this.onTap,
      this.prefixIcon,
      this.inputAction,
      this.hintStyle,
      this.borderRadius,
      this.borderColor,
      this.fillColor,
      this.maxlines,
      this.style,
      this.onSubmitted,
      this.suffixIconOnTap,
      this.contentPadding,
      this.focusNode,
      this.onChanged});

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode: widget.focusNode,
      maxLines: widget.isPassword ? 1 : (widget.maxlines ?? 1),
      controller: widget.controller,
      obscureText: _obscureText,
      cursorColor: Colors.black,
      cursorRadius: Radius.circular(8.r),
      keyboardType: widget.keyboardType,
      onChanged: widget.onChanged,
      textInputAction: widget.inputAction,
      style: widget.style ??
          TextStyle(
            color: const Color(0xFF191919),
            fontSize: 16.sp,
            fontFamily: 'Geist',
            fontWeight: FontWeight.w500,
          ),
      decoration: InputDecoration(
          fillColor: widget.fillColor ?? Colors.white,
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 14.r),
            borderSide: const BorderSide(color: Color(0xFFE5E5E5)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 14.r),
            borderSide: const BorderSide(color: Color(0xFFE5E5E5)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 14.r),
            borderSide: BorderSide(
                color: widget.borderColor ?? const Color(0xFFE5E5E5)),
          ),
          hintText: widget.hintText,
          hintStyle: widget.hintStyle ??
              TextStyle(
                color: const Color(0xFF888E9C),
                fontSize: 16.sp,
                fontFamily: 'Geist',
                fontWeight: FontWeight.w500,
              ),
          suffixIcon: widget.isPassword
              ? GestureDetector(
                  onTap: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                  child: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                    color: _obscureText ? Colors.amber : Colors.green,
                  ),
                )
              : (widget.suffixIcon != null
                  ? GestureDetector(
                      onTap: widget.suffixIconOnTap,
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: SvgPicture.asset(
                          widget.suffixIcon!,
                          height: 20.h,
                          width: 20.w,
                        ),
                      ),
                    )
                  : null),
          prefixIcon: widget.prefixIcon != null
              ? Padding(
                  padding: EdgeInsets.all(16.r),
                  child: SvgPicture.asset(
                    widget.prefixIcon!,
                    height: 20.h,
                    width: 20.w,
                  ),
                )
              : null,
          contentPadding: widget.contentPadding ??
              EdgeInsets.symmetric(horizontal: 16.w, vertical: 9.h)),
      validator: widget.validator,
      readOnly: widget.readOnly,
      onTap: widget.onTap,
      onFieldSubmitted: widget.onSubmitted,
    );
  }
}
