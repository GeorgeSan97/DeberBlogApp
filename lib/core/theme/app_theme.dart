import 'package:blog_app/core/theme/app_color_pallete.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static _border([Color color = AppColorPalette.borderColor]) =>
      OutlineInputBorder(
        borderSide: BorderSide(
          color: color,
          width: 3,
        ), 
        borderRadius: BorderRadius.circular(10),
      ); 

  static final darkThemeMode = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: AppColorPalette.backgroundColor,
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: EdgeInsets.all(27),
      enabledBorder: _border(),
      focusedBorder: _border(AppColorPalette.gradient2),
    ), 
  appBarTheme: AppBarTheme(
      backgroundColor: AppColorPalette.backgroundColor,
    ),
  );
}

