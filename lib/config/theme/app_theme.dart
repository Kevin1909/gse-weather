

import 'package:flutter/material.dart';

const Color primaryColor = Color(0xFF1E2A3A);    
const Color secondaryColor = Color(0xFF2D3F55);   
const Color accentColor = Color(0xFF4FC3F7);       
const Color cardColor = Color(0xFF243447);         
const Color textPrimary = Color(0xFFFFFFFF);       
const Color textSecondary = Color(0xFFB0BEC5);     

class AppTheme {
  ThemeData getTheme() => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: primaryColor,
    colorScheme: ColorScheme.dark(
      primary: accentColor,
      secondary: secondaryColor,
      surface: cardColor,
    ),
    cardTheme: const CardThemeData(
      color: cardColor,
      elevation: 0,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(color: textPrimary, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(color: textPrimary),
      bodyMedium: TextStyle(color: textSecondary),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryColor,
      foregroundColor: textPrimary,
      elevation: 0,
    ),
  );
}