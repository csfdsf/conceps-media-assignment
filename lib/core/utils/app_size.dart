import 'package:flutter/material.dart';

class AppSize {
  static late double screenWidth;
  static late double screenHeight;

  static void init(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    screenWidth = mediaQuery.size.width;
    screenHeight = mediaQuery.size.height;
  }

  // Width percentage
  static double w(double value) => screenWidth * value / 375;

  // Height percentage
  static double h(double value) => screenHeight * value / 812;
}
