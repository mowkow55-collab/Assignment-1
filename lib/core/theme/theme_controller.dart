import 'package:flutter/material.dart';

class ThemeController {
  // Global ValueNotifier used by the app to switch theme mode
  // Default to dark only as requested
  static final ValueNotifier<ThemeMode> themeMode = ValueNotifier(
    ThemeMode.light,
  );

  static void toggle() {
    themeMode.value = themeMode.value == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;
  }
}
