import 'package:flutter/material.dart';

abstract class customTextTheme {
  static TextStyle get HeadlineH1 => TextStyle(
    fontSize: 52,
    fontFamily: "JakartaSans",
  );
  static TextStyle get HeadlineH2 => HeadlineH1.copyWith(fontSize: 28);
  static TextStyle get HeadlineH3 => HeadlineH1.copyWith(fontSize: 24);

  static TextStyle get HeadlineH4 => HeadlineH1.copyWith(fontSize: 20);
  static TextStyle get HeadlineH5 => HeadlineH1.copyWith(fontSize: 16);
  static TextStyle get HeadlineH6 => HeadlineH1.copyWith(fontSize: 14);

  static TextStyle get BodyExtLarg => HeadlineH1.copyWith(fontSize: 18);
  static TextStyle get BodyLarg => HeadlineH5.copyWith();
  static TextStyle get BodyMedium => HeadlineH6.copyWith();
  static TextStyle get BodySmall => HeadlineH1.copyWith(fontSize: 14.5);
  static TextStyle get BodyExtSmall => HeadlineH1.copyWith(fontSize: 10);
  static TextStyle get BodyTiny => HeadlineH1.copyWith(fontSize: 8);
}
class customWeight{
  static FontWeight get bold=>FontWeight.w800;
  static FontWeight get semiBold=>FontWeight.w700;
  static FontWeight get medium=>FontWeight.w600;
  static FontWeight get regular=>FontWeight.w400;
}