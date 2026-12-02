import 'package:flutter/material.dart';
import 'package:garda/features/home/home_screen.dart';
import 'package:garda/features/home/widgets/curved_bottom_nav.dart';
import 'package:garda/features/siswi/Siswi/siswi_screen.dart';
import 'package:garda/features/checkup/student_health_history_screen.dart';
import 'package:garda/features/checkup/monthly_checkup_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;
  final GlobalKey<NavigatorState> _nestedNavKey = GlobalKey<NavigatorState>();

  Widget _buildTabScreen(int index) {
    switch (index) {
      case 0:
        return const HomeScreen();
      case 1:
        return const SiswiScreen();
      case 2:
        return const StudentHealthHistoryScreen();
      case 3:
        return const MonthlyCheckupScreen();
      default:
        return const HomeScreen();
    }
  }

  void _selectTab(int index) {
    setState(() => _currentIndex = index);
    _nestedNavKey.currentState?.pushAndRemoveUntil(
      PageRouteBuilder(
        pageBuilder: (_, _, _) => _buildTabScreen(index),
        transitionDuration: Duration.zero,
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (_nestedNavKey.currentState?.canPop() ?? false) {
          _nestedNavKey.currentState?.pop();
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF141414),
        extendBody: true,
        body: Navigator(
          key: _nestedNavKey,
          onGenerateRoute: (_) => MaterialPageRoute(
            builder: (_) => _buildTabScreen(_currentIndex),
          ),
        ),
        bottomNavigationBar: CurvedBottomNav(
          currentIndex: _currentIndex,
          onTabSelected: _selectTab,
        ),
      ),
    );
  }
}