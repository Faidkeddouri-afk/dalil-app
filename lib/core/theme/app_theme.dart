// lib/core/theme/app_theme.dart
import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/dimensions.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: kBg,
        colorScheme: const ColorScheme.dark(
          primary: kViolet,
          secondary: kVioletLight,
          surface: kBg2,
          error: kRed,
          onPrimary: kTx1,
          onSecondary: kTx1,
          onSurface: kTx1,
        ),
        fontFamily: 'Cairo',
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontSize: kFs32, fontWeight: FontWeight.w700, color: kTx1),
          displayMedium: TextStyle(fontSize: kFs28, fontWeight: FontWeight.w700, color: kTx1),
          headlineLarge: TextStyle(fontSize: kFs24, fontWeight: FontWeight.w700, color: kTx1),
          headlineMedium: TextStyle(fontSize: kFs20, fontWeight: FontWeight.w600, color: kTx1),
          titleLarge: TextStyle(fontSize: kFs18, fontWeight: FontWeight.w600, color: kTx1),
          titleMedium: TextStyle(fontSize: kFs16, fontWeight: FontWeight.w600, color: kTx1),
          bodyLarge: TextStyle(fontSize: kFs16, fontWeight: FontWeight.w400, color: kTx1),
          bodyMedium: TextStyle(fontSize: kFs14, fontWeight: FontWeight.w400, color: kTx2),
          bodySmall: TextStyle(fontSize: kFs12, fontWeight: FontWeight.w400, color: kTx3),
          labelLarge: TextStyle(fontSize: kFs16, fontWeight: FontWeight.w600, color: kTx1),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: kBg3,
          contentPadding: const EdgeInsets.symmetric(horizontal: kPad16, vertical: kPad16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(kRadius12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(kRadius12),
            borderSide: const BorderSide(color: Colors.white12),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(kRadius12),
            borderSide: const BorderSide(color: kViolet, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(kRadius12),
            borderSide: const BorderSide(color: kRed),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(kRadius12),
            borderSide: const BorderSide(color: kRed, width: 1.5),
          ),
          hintStyle: const TextStyle(color: kTx3, fontFamily: 'Cairo'),
          labelStyle: const TextStyle(color: kTx2, fontFamily: 'Cairo'),
          errorStyle: const TextStyle(color: kRed, fontFamily: 'Cairo'),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kViolet,
            foregroundColor: kTx1,
            minimumSize: const Size(double.infinity, kBtnHeight),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(kRadius12),
            ),
            textStyle: const TextStyle(
              fontSize: kFs16,
              fontWeight: FontWeight.w600,
              fontFamily: 'Cairo',
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: kVioletLight,
            minimumSize: const Size(double.infinity, kBtnHeight),
            side: const BorderSide(color: kViolet),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(kRadius12),
            ),
            textStyle: const TextStyle(
              fontSize: kFs16,
              fontWeight: FontWeight.w600,
              fontFamily: 'Cairo',
            ),
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: kBg,
          foregroundColor: kTx1,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: kFs18,
            fontWeight: FontWeight.w600,
            color: kTx1,
            fontFamily: 'Cairo',
          ),
        ),
        dividerTheme: const DividerThemeData(color: Colors.white12, thickness: 1),
        cardTheme: CardThemeData(
          color: kBg2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(kRadius16),
          ),
          elevation: 0,
        ),
        chipTheme: ChipThemeData(
          backgroundColor: kBg3,
          selectedColor: kVioletDark,
          labelStyle: const TextStyle(color: kTx1, fontFamily: 'Cairo', fontSize: kFs12),
          side: const BorderSide(color: Colors.white12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(kRadiusFull),
          ),
          padding: const EdgeInsets.symmetric(horizontal: kPad12, vertical: kPad4),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: kBg2,
          selectedItemColor: kViolet,
          unselectedItemColor: kTx3,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: kBg3,
          contentTextStyle: const TextStyle(color: kTx1, fontFamily: 'Cairo'),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(kRadius12)),
          behavior: SnackBarBehavior.floating,
        ),
      );
}
