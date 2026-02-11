import 'package:flutter/material.dart';
import 'package:facturo_ai/utils/app_theme.dart';
import 'package:facturo_ai/screens/auth/login_screen.dart';

void main() {
  runApp(const FacturoApp());
}

class FacturoApp extends StatelessWidget {
  const FacturoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Facturo AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const LoginScreen(),
    );
  }
}
