import 'package:flutter/material.dart';

class SearchBarProvider extends ChangeNotifier {
  String _symbol = 'AAPL';
  bool _navigate = false;

  String get symbol => _symbol;
  bool get navigate => _navigate;

  set setText(String value) {
    _symbol = value;
    notifyListeners();
  }

  set setNavigationStatus(bool value) {
    _navigate = value;
    notifyListeners();
  }

  void resetNavigation() {
    _navigate = false;
  }
}
