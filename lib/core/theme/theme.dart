import 'package:flutter/material.dart';

class AppTheme {
  static final appTheme = ThemeData(
    // textTheme: ThemeData.dark().textTheme.apply(fontFamily: 'Raleway'),
    fontFamily: 'Raleway',
    brightness: Brightness.light,

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black,
        minimumSize: const Size(double.infinity, 60),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.all(27),

      border: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.black38, width: 3),
        borderRadius: BorderRadius.circular(10),
      ),

      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.black38, width: 3),
        borderRadius: BorderRadius.circular(10),
      ),

      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.black, width: 3),
        borderRadius: BorderRadius.circular(10),
      ),
    ),
  );
}
