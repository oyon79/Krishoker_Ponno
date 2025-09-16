// main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/utils/theme_provider.dart';
import 'core/constants/strings.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/auth/screens/otp_screen.dart';
import 'features/auth/screens/registration_screen.dart';
import 'features/dashboard/dashboard_screen.dart';
import 'services/user_provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: Strings.appName,
            theme: themeProvider.lightTheme,
            darkTheme: themeProvider.darkTheme,
            themeMode: themeProvider.themeMode,
            initialRoute: '/login',
            routes: {
              '/login': (context) => LoginScreen(),
              '/otp': (context) => OtpScreen(),
              '/register': (context) => RegistrationScreen(),
              '/dashboard': (context) => DashboardScreen(),
            },
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}