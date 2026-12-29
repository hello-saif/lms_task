import 'package:flutter/material.dart';
import 'package:ims_task/assets_helper/app_colors.dart';

final class CustomTheme {
  CustomTheme._();
  static const MaterialColor kToDark = MaterialColor(
    0xFFF9500A, // 0% comes in here, this will be color picked if no shade is selected when defining a Color property which doesn’t require a swatch.
    <int, Color>{
      100: Colors.black, //20%
      200: Colors.black, //30%
      300: Colors.black, //40%
      400: Colors.black, //50%
      500: Colors.black, //60%
      600: Colors.black, //70%
      700: Colors.black, //80%
      800: Colors.black, //80%
      900: Colors.black, //80%
    },
  );
  static ThemeData get mainTheme {
    return ThemeData(
      primaryColor: AppColors.primaryColor,
      primarySwatch: CustomTheme.kToDark,
      scaffoldBackgroundColor: Color(0xFF17132F),
    );
  }
}
