import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ims_task/constants/app_constants.dart';

class ThemeProvider extends ChangeNotifier {
  final GetStorage _box = GetStorage();
  late ValueNotifier<bool> themeController;
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  ThemeProvider() {
    final storedValue = _box.read(kKeyDarkMode) ?? false;
    _isDarkMode = storedValue;
    themeController = ValueNotifier<bool>(_isDarkMode);
    log("📥 Init Theme: $_isDarkMode");
  }

  void toggleTheme(bool isDark) {
    _isDarkMode = isDark;
    themeController.value = isDark;
    
    _saveThemeToPrefs(isDark);
    log("🔄 Theme toggled: $isDark");
    notifyListeners();
  }

  Future<void> _saveThemeToPrefs(bool isDark) async {
    await _box.write(kKeyDarkMode, isDark);
    log("💾 Saved to storage: $isDark");
  }
  
}
