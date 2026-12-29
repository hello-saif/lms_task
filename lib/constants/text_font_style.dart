import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ims_task/assets_helper/app_colors.dart';

class TextFontStyle {
  //Initialising Constructor
  TextFontStyle._();

  // ================= Headline (Bold/SemiBold - Titles) =================
  static final headline24c161C24StyleSoraW700 = GoogleFonts.sora(
    color: Colors.black,
    fontSize: 24.sp,
    fontWeight: FontWeight.w700,
  );

    static TextStyle get authTitle => GoogleFonts.sora(
    color: Colors.white,
    fontSize: 28.sp,
    fontWeight: FontWeight.w700,
  );

  static TextStyle get authSubtitle =>
      GoogleFonts.sora(color: Colors.white70, fontSize: 14.sp, height: 1.5);

  static TextStyle get authLabel => GoogleFonts.sora(
    color: Colors.white,
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
  );

  static TextStyle get authLink => GoogleFonts.sora(
    color: AppColors.warmAccent,
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
  );

  static TextStyle get authInput =>
      GoogleFonts.sora(color: const Color(0xFF191919), fontSize: 14.sp);

  static TextStyle get authHint =>
      GoogleFonts.sora(color: const Color(0xFF888E9C), fontSize: 14.sp);
  //Initialising Constructor
}
