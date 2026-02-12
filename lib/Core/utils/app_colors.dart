import 'package:flutter/material.dart';

abstract class AppColors {
  static const Color primary = Color(0xff122456);
  static const Color secondary = Color(0xff8891aa);
  static const Color background = Color(0xffffffff);
  static const Color surface = Color(0xffffffff);
  static const Color onSurface = Color(0xff121212);
  static const Color babyBlueColor = Color(0xffE1E8F9);

  static const Color onPrimary = Color(0xffffffff); // أبيض للنص على primary
  static const Color onSecondary = Color(0xffffffff); // أبيض للنص على secondary
  static const Color onBackground = Color(0xff121212);

  static const Color primaryContainer = Color(0x7f122456); // primary50
  static const Color secondaryContainer = Color(0x33122456); // primary20

  static const Color success = Color(0xff27c627);
  static const Color warning = Color(0xffe6cc24);
  static const Color error = Color(0xffd01111);
  static const Color onError = Color(0xffffffff);
}
