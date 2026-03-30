import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'breath_screen.dart';
import 'bubble_screen.dart';
import 'scratch_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0; // default: Nefes

  static const _screens = [
    BreathScreen(),
    BubbleScreen(),
    ScratchScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        backgroundColor: AppColors.lightPurple.withOpacity(0.6),
        indicatorColor: AppColors.lightPurple,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.air_outlined),
            selectedIcon: Icon(Icons.air, color: AppColors.deepPurple),
            label: 'Nefes',
          ),
          NavigationDestination(
            icon: Icon(Icons.bubble_chart_outlined),
            selectedIcon: Icon(Icons.bubble_chart, color: AppColors.deepPurple),
            label: 'Balonlar',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_fix_high_outlined),
            selectedIcon: Icon(Icons.auto_fix_high, color: AppColors.deepPurple),
            label: 'Kazı-Kazan',
          ),
        ],
      ),
    );
  }
}
