// core/utils/theme_provider.dart
import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  final MaterialColor _primarySwatch = Colors.green;

  ThemeMode get themeMode => _themeMode;

  void toggleTheme(bool isDark) {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  ThemeData get lightTheme => ThemeData(
    primarySwatch: _primarySwatch,
    primaryColor: _primarySwatch[700],
    brightness: Brightness.light,
    fontFamily: 'Kalpurush',
    appBarTheme: AppBarTheme(
      color: _primarySwatch[800],
      iconTheme: IconThemeData(color: Colors.white),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: _primarySwatch[800],
      unselectedItemColor: Colors.grey[600],
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _primarySwatch[700],
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
  );

  ThemeData get darkTheme => ThemeData(
    primarySwatch: _primarySwatch,
    primaryColor: _primarySwatch[700],
    brightness: Brightness.dark,
    fontFamily: 'Kalpurush',
    appBarTheme: AppBarTheme(
      color: _primarySwatch[900],
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: _primarySwatch[300],
      unselectedItemColor: Colors.grey[500],
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _primarySwatch[700],
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
  );
}