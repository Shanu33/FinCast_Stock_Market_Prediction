import 'package:flutter/material.dart';
import 'package:mini_project_5thsem/Theme/color_config.dart';

abstract class AppTheme{
    static ThemeData get light=>ThemeData(
    primarySwatch: green,
        colorScheme: ColorScheme.fromSwatch(
            primarySwatch: green,
        ).copyWith(
            secondary: brightRed
        )
    );
    static ThemeData get Dark=>ThemeData();
}