import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app_theme.dart';

class ThemeController extends GetxController {
  final _themeMode = ThemeMode.system.obs;

  ThemeMode get themeMode => _themeMode.value;

  void toggleTheme() {
    _themeMode.value = _themeMode.value == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;
  }

  ThemeData get lightTheme => AppTheme.light;

  ThemeData get darkTheme => AppTheme.dark;
}
