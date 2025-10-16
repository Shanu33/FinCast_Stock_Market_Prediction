import 'package:flutter/material.dart';

class MenuProvider extends ChangeNotifier {
  bool _mainMenuVisible = false;
  bool _themeModeMenuVisible = false;
  bool _themeColorMenuVisible = false;

  bool get mainMenuVisible => _mainMenuVisible;
  bool get themeModeMenuVisible => _themeModeMenuVisible;
  bool get themeColorMenuVisible => _themeColorMenuVisible;

  void showMainMenu() {
    _mainMenuVisible = true;
    _themeModeMenuVisible = false;
    _themeColorMenuVisible = false;
    notifyListeners();
  }

  void showThemeModeMenu() {
    _mainMenuVisible = false;
    _themeModeMenuVisible = true;
    _themeColorMenuVisible = false;
    notifyListeners();
  }

  void showThemeColorMenu() {
    _mainMenuVisible = false;
    _themeModeMenuVisible = false;
    _themeColorMenuVisible = true;
    notifyListeners();
  }

  void hideAll() {
    _mainMenuVisible = false;
    _themeModeMenuVisible = false;
    _themeColorMenuVisible = false;
    notifyListeners();
  }
}
