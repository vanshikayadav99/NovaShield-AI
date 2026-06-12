import 'package:flutter/material.dart';

import 'dashboard_screen.dart';
import 'reports_screen.dart';
import 'copilot_screen.dart';
import 'settings_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  int currentIndex = 0;

  final List<Widget> pages = const [

    DashboardScreen(),
    ReportsScreen(),
    CopilotScreen(),
    SettingsScreen(),

  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: pages[currentIndex],

      bottomNavigationBar: NavigationBar(

        height: 75,

        backgroundColor: const Color(0xFF102A52),

        selectedIndex: currentIndex,

        indicatorColor: const Color(0xFF1A6DFF),

        onDestinationSelected: (index){

          setState(() {

            currentIndex=index;

          });

        },

        destinations: const [

          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: "Home",
          ),

          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: "Reports",
          ),

          NavigationDestination(
            icon: Icon(Icons.smart_toy_outlined),
            selectedIcon: Icon(Icons.smart_toy),
            label: "Copilot",
          ),

          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: "Settings",
          ),

        ],

      ),

    );

  }
}