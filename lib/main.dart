import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CardMeApp());
}

class CardMeApp extends StatefulWidget {
  const CardMeApp({super.key});

  @override
  State<CardMeApp> createState() => _CardMeAppState();
}

class _CardMeAppState extends State<CardMeApp> {
  bool _isDark = true;

  void _toggleTheme() => setState(() => _isDark = !_isDark);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CardMe',
      debugShowCheckedModeBanner: false,
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF7C3AED), // Main brand color
          surface: Color(0xFFF8F7FA), // Soft grey background
        ),
        fontFamily: 'Inter',
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF7C3AED),
          surface: Color(0xFF07050E), // Deep luxury black
        ),
        fontFamily: 'Inter',
      ),
      home: SplashScreen(onToggleTheme: _toggleTheme),
    );
  }
}
