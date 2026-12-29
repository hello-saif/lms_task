import 'package:get/get.dart';

class AuthValidators {
  AuthValidators._();

  static String? name(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Name is required'.tr : null;

  static String? email(String? v) =>
      GetUtils.isEmail(v?.trim() ?? '') ? null : 'Enter a valid email'.tr;

  static String? password(String? v) => (v == null || v.length < 6)
      ? 'Password must be at least 6 characters'.tr
      : null;

  static String? confirm(String? v, String original) =>
      (v == null || v.isEmpty || v != original)
          ? 'Passwords do not match'.tr
          : null;
}
