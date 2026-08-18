import 'package:flutter/material.dart';
import 'screens/onboarding_screen.dart';
import 'theme/design_system.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Travel App',
      theme: AppTheme.theme,
      home: const OnboardingScreen(),
    );
  }
}
