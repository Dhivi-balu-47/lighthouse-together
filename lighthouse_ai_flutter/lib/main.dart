import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'client.dart';
import 'screens/lighthouse_home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const ProviderScope(child: LighthouseApp()));
}

class LighthouseApp extends StatelessWidget {
  const LighthouseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lighthouse Together',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF071A2B),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFD7B46A),
          onPrimary: Color(0xFF071A2B),
          secondary: Color(0xFF79A7A8),
          surface: Color(0xFF102A3D),
          onSurface: Color(0xFFF7F1DF),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF102A3D),
          hintStyle: const TextStyle(color: Color(0xFF9FB0B9)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF315466)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF315466)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFD7B46A), width: 2),
          ),
          labelStyle: const TextStyle(color: Color(0xFFD7B46A)),
        ),
        cardTheme: const CardThemeData(
          color: Color(0xFF102A3D),
          elevation: 0,
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFFD7B46A),
            foregroundColor: const Color(0xFF071A2B),
            padding: const EdgeInsets.symmetric(vertical: 18),
            textStyle: const TextStyle(fontWeight: FontWeight.w800),
          ),
        ),
      ),
      home: const LighthouseHomeScreen(),
    );
  }
}
