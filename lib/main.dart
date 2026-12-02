import 'package:flutter/material.dart';
import 'package:garda/core/theme/app_theme.dart';
import 'package:garda/features/home/main_navigation_screen.dart';

void main() {
  runApp(const GardaApp());
}

class GardaApp extends StatelessWidget {
  const GardaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Garda',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const MainNavigationScreen(),
    );
  }
}