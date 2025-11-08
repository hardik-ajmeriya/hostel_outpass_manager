import 'package:flutter/material.dart';

/// App theme mode provider with toggle.
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;
  bool get isDark => _themeMode == ThemeMode.dark;

  void toggle() {
    _themeMode = isDark ? ThemeMode.light : ThemeMode.dark;
    // TODO: persist with SharedPreferences if needed.
    notifyListeners();
  }
}

