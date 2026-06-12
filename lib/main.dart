import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';
void main() {
  runApp(const NovaShieldAI());
}

class NovaShieldAI extends StatelessWidget {
  const NovaShieldAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NovaShield AI',
      theme: AppTheme.darkTheme,
      home: const SplashScreen(),
    );
  }
}