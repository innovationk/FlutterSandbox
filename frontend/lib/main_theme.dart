import 'package:flutter/material.dart';

ThemeData mainTheme() {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.lightGreenAccent,
      brightness: Brightness.light,
    ),
    textTheme: TextTheme(titleLarge: TextStyle(color: Colors.green)),
  );
}
