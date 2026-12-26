import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/commonlight_home_screen.dart';
import 'screens/sign_in_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const CommonlightApp());
}

class CommonlightApp extends StatelessWidget {
  const CommonlightApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF315C4C);
    return MaterialApp(
      title: 'Commonlight',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
        scaffoldBackgroundColor: const Color(0xFFF7F7F2),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFFE8E9E2)),
          ),
        ),
      ),
      home: const SignInScreen(child: CommonlightHomeScreen()),
    );
  }
}
