import 'package:flutter/material.dart';
import 'features/auth/screens/login_screen.dart';
import 'theme/garda_colors.dart';

void main() {
  runApp(const GardaApp());
}

class GardaApp extends StatelessWidget {
  const GardaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Garda Keasramaan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: GardaColors.bg,
      ),
      home: const LoginScreen(),
    );
  }
}