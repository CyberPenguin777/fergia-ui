import 'package:flutter/material.dart';

class AppColors {
  // Brand Colors
  static const Color primaryGreen = Color(0xFF2EB67D); // Sustainability
  static const Color secondaryBlue = Color(0xFF36C5F0); // Technology
  static const Color alertRed = Color(0xFFE01E5B); // Alerts
  static const Color warningOrange = Color(0xFFECB22E); // Warnings
  
  // Backgrounds (Dark Mode)
  static const Color background = Color(0xFF0F0F0F);
  static const Color surface = Color(0xFF1C1C1E);
  static const Color surfaceElevated = Color(0xFF2C2C2E);
  
  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFAAAAAA);
  
  // Gradients
  static const LinearGradient dashboardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF0F2027),
      Color(0xFF203A43),
      Color(0xFF2C5364),
    ],
  );

  static const LinearGradient energyGradient = LinearGradient(
    colors: [primaryGreen, secondaryBlue],
    begin: Alignment.bottomLeft,
    end: Alignment.topRight,
  );
}
