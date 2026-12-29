import 'package:flutter/material.dart';

class AppColors {
  AppColors._();


  static const Color warmAccent = Color(0xFFE8834A);
  static const Color warmAccentLight = Color(0xFFFFEEE5);
  static const Color warmAccentDark = Color(0xFFC95F2E);
  static const Color primaryColor = Color(0xFF2E7D32);
  static const Color primaryDark = Color(0xFF1B5E20);
  static const Color primaryLight = Color(0xFFE8F5E9);

 static const Gradient mealGradient = LinearGradient(
    colors: [
      Color(0xFF2E7D32),
      Color(0xFFF4B942),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
