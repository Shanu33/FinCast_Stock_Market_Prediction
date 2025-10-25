// screen_utils.dart
import 'package:flutter/material.dart';

class ScreenSize {
  static late double Width;
  static late double Height;

  static void init(BuildContext context) {
    final size = MediaQuery.of(context).size;
    Width = size.width / 100;
    Height = size.height / 100;
  }
}
