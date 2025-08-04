import 'package:flutter/material.dart';

class ZohAppTheme {
  ZohAppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness:Brightness.light,
    fontFamily: 'Roboto',
    primaryColor: Colors.blueGrey,
    scaffoldBackgroundColor: Colors.white,
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: 'Roboto',
    primaryColor:Colors.blueGrey,
    scaffoldBackgroundColor: Colors.black,
  );
}