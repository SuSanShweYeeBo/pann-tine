import 'package:flutter/material.dart';
import 'screens/signin_screen.dart';

void main() {
  runApp(const PannTineApp());
}

class PannTineApp extends StatelessWidget {
  const PannTineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PANN TINE',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF6B35),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Inter',
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      home: const SignInScreen(),
    );
  }
}
