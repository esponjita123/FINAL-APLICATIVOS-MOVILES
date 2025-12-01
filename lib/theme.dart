import 'package:flutter/material.dart';

const Color _deepBlue = Color(0xFF0B2545);
const Color _softGold = Color(0xFFD4A76A);
const Color _card = Color(0xFFF7F8FA);

final ThemeData appTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,

  // Colores principales
  primaryColor: _deepBlue,
  colorScheme: ColorScheme.fromSeed(
    seedColor: _deepBlue,
    brightness: Brightness.light,
  ).copyWith(
    primary: _deepBlue,
    secondary: _softGold,
    onPrimary: Colors.white,
  ),

  scaffoldBackgroundColor: const Color(0xFFF2F4F8),

  // AppBar elegante minimal
  appBarTheme: const AppBarTheme(
    centerTitle: true,
    backgroundColor: _deepBlue,
    foregroundColor: Colors.white,
    elevation: 0,
    shadowColor: Colors.transparent,
  ),




  // Botones elevados estilo premium
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: _deepBlue,
      foregroundColor: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
    ),
  ),

  // Tipografías elegantes
  textTheme: const TextTheme(
    titleLarge: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w700,
      color: _deepBlue,
    ),
    titleMedium: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: _deepBlue,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: Color(0xFF263238),
    ),
  ),
);
