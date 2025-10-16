import 'package:flutter/material.dart';

Map<int, Color> primarySwatch = {
  50: Color(0xFFEEFCEF),
  100: Color(0xFFCAF7CD),
  200: Color(0xFFB1F3B5),
  300: Color(0xFF8DEE93),
  400: Color(0xFF77EA7E),
  500: Color(0xFF55E55E), // main color
  600: Color(0xFF4DD056),
  700: Color(0xFF3CA343),
  800: Color(0xFF2F7E34),
  900: Color(0xFF246027),
};

Map<int, Color> secondarySwatch1= {
  50: Color(0xFFFFF2F7),
  100: Color(0xFFFFC4C6),
  200: Color(0xFFFF9C9F),
  300: Color(0xFFFF7378),
  400: Color(0xFFFF4B51),
  500: Color(0xFFE9383E), // main color
  600: Color(0xFFC7252B),
  700: Color(0xFFA5161B),
  800: Color(0xFF830B0F),
  900: Color(0xFF610306),
};

Map<int, Color> secondarySwatch2= {
  50: Color(0xFFE7F2FF),
  100: Color(0xFFBDDBFF),
  200: Color(0xFF92C3FF),
  300: Color(0xFF68ACFF),
  400: Color(0xFF3D95FF),
  500: Color(0xFF0675FB), // main color
  600: Color(0xFF005CCA),
  700: Color(0xFF0049A1),
  800: Color(0xFF003779),
  900: Color(0xFF002450),
};

MaterialColor green = MaterialColor(0xFF55E55E, primarySwatch);
MaterialColor brightRed = MaterialColor(0xFFE9383E, secondarySwatch1);
MaterialColor vividBlue = MaterialColor(0xFF0675FB, secondarySwatch2);

class Neutral {
  static Color get black=>Color(0xFF000000);
  static Color get grey=>Color(0xFF333333);
  static Color get lightSilver=>Color(0xFFD9D9D9);
  static Color get flashWhite=>const Color(0xFFF0F0F0);
  static Color get white=>Color(0xFFFFFFFF);
}
class DarkMode{
  static Color get grey=>Color(0xFF0E0E0E);
  static Color get charcoal=>Color(0xFF181818);
}
class Gradient{
  static Color get primary =>Color(0xA55E55E);
  static Color get secondary=>Color(0xBD55E55E);
}

