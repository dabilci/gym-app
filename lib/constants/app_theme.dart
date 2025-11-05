import 'package:flutter/material.dart';

class AppTheme {
  // Background Colors
  static const Color backgroundColor = Colors.black;
  static const Color appBarColor = Colors.black;
  static const Color drawerBackgroundColor = Colors.black87;

  // Button Colors
  static const Color buttonColor = Color(0xFFFFD700); // Gold/Yellow
  static const Color buttonTextColor = Colors.black;

  // Icon Colors
  static const Color appBarIconColor = Colors.white;

  // Text Colors
  static const Color drawerItemTextColor = Colors.white;
  static const Color primaryTextColor = Colors.white;

  // Asset Paths
  static const String logoPath = 'assets/images/logo.png';
  static const String trainingIconPath = 'assets/images/training_icon.png';
  static const String exerciseIconPath = 'assets/images/exercise_icon.png';
  static const String infoIconPath = 'assets/images/info_icon.png';

  // Button Styling
  static ButtonStyle get primaryButtonStyle => ElevatedButton.styleFrom(
        backgroundColor: buttonColor,
        foregroundColor: buttonTextColor,
        minimumSize: const Size(300, 120),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        elevation: 5,
      );
}
