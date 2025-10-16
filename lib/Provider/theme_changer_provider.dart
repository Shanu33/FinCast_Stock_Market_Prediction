import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mini_project_5thsem/Theme/color_config.dart';

class ThemeChangerProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  Color _themeColor = green;

  ThemeMode get getThemeMode => _themeMode;
  Color get getThemeColor => _themeColor;

  ThemeChangerProvider() {
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();

    final savedMode = prefs.getString('themeMode');
    final savedColor = prefs.getString('themeColor');

    if (savedMode != null) {
      _themeMode = _stringToThemeMode(savedMode);
    }

    if (savedColor != null) {
      _themeColor = _stringToColor(savedColor);
    }

    notifyListeners();
  }

  set setThemeColor(Color color) {
    _themeColor = color;
    _savePreferences();
    notifyListeners();
  }

  set setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    _savePreferences();
    notifyListeners();
  }

  Future<void> _savePreferences() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('themeMode', _themeMode.toString());
    prefs.setString('themeColor', _colorToString(_themeColor));
  }

  ThemeMode _stringToThemeMode(String value) {
    switch (value) {
      case 'ThemeMode.dark':
        return ThemeMode.dark;
      case 'ThemeMode.light':
        return ThemeMode.light;
      case 'ThemeMode.system':
        return ThemeMode.system;
      default:
        return ThemeMode.light;
    }
  }

  String _colorToString(Color color) {
    if (color == green) return 'green';
    if (color == vividBlue) return 'vividBlue';
    if (color == brightRed) return 'brightRed';
    return 'green';
  }

  Color _stringToColor(String colorName) {
    switch (colorName) {
      case 'vividBlue':
        return vividBlue;
      case 'brightRed':
        return brightRed;
      case 'green':
      default:
        return green;
    }
  }
}
