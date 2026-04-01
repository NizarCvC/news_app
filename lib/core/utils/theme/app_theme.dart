import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get appTheme => ThemeData(
    colorScheme: .fromSeed(seedColor: Colors.deepPurple),
    useMaterial3: true,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(backgroundColor: Colors.white),
  );
}
