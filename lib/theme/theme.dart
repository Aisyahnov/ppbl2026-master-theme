import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: Colors.white,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.lightBlue,
    brightness: Brightness.light,
    surface: Colors.white,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.lightBlue,
    foregroundColor: Colors.black,
    elevation: 0,
    centerTitle: true,
    titleTextStyle: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      side: const BorderSide(color: Colors.blue),
      foregroundColor: Colors.black,
    ),
  ),
  textTheme: ThemeData.light().textTheme.copyWith(
        displayLarge: const TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: Colors.black,
          fontFamily: 'Pepperidge Script',
        ),
        headlineSmall: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
        bodyLarge: const TextStyle(fontSize: 18, color: Colors.black87),
        bodyMedium: const TextStyle(fontSize: 16, color: Colors.black54),
        labelMedium: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
        bodySmall: GoogleFonts.abel(
          fontSize: 16,
          fontWeight: FontWeight.w100,
          color: Colors.black87,
        ),
      ),
  primarySwatch: Colors.blue,
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Colors.lightBlue,
    selectedItemColor: Colors.orange,
    unselectedItemColor: Colors.white54,
  ),
  navigationBarTheme: NavigationBarThemeData(
    backgroundColor: Colors.red[400],
    indicatorColor: Colors.red[700],
    labelTextStyle: WidgetStateProperty.all(
      const TextStyle(color: Colors.white),
    ),
    iconTheme: WidgetStateProperty.all(
      const IconThemeData(color: Colors.white),
    ),
  ),
);

ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: Colors.grey[900],
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.blueGrey,
    brightness: Brightness.dark,
    surface: const Color(0xFF424242),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF424242),
    foregroundColor: Colors.white,
    elevation: 0,
    centerTitle: true,
    titleTextStyle: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF616161),
      foregroundColor: Colors.white,
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      side: const BorderSide(color: Color(0xFFBDBDBD)),
      foregroundColor: Colors.white,
    ),
  ),
  textTheme: ThemeData.dark().textTheme.copyWith(
        displayLarge: const TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          fontFamily: 'Pepperidge Script',
        ),
        headlineSmall: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        bodyLarge: const TextStyle(fontSize: 18, color: Colors.white),
        bodyMedium: const TextStyle(fontSize: 16, color: Colors.white70),
        labelMedium: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
        bodySmall: GoogleFonts.abel(
          fontSize: 16,
          fontWeight: FontWeight.w100,
          color: Colors.white,
        ),
      ),
  primarySwatch: Colors.blueGrey,
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Color(0xFF424242),
    selectedItemColor: Colors.orange,
    unselectedItemColor: Colors.white54,
  ),
  navigationBarTheme: NavigationBarThemeData(
    backgroundColor: Colors.red[700],
    indicatorColor: Colors.red[900],
    labelTextStyle: WidgetStateProperty.all(
      const TextStyle(color: Colors.white),
    ),
    iconTheme: WidgetStateProperty.all(
      const IconThemeData(color: Colors.white),
    ),
  ),
);
