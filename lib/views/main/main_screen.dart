import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/navigation_controller.dart';
import '../attendance/attendance_screen.dart';
import '../home/home_screen.dart';
import '../requests/request_list_screen.dart';
import '../settings/settings_screen.dart';
import 'widgets/custom_bottom_navigation.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<NavigationController>();
    const screens = [
      HomeScreen(),
      AttendanceScreen(),
      RequestListScreen(),
      SettingsScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: controller.selectedIndex, children: screens),
      bottomNavigationBar: CustomBottomNavigation(
        currentIndex: controller.selectedIndex,
        onTap: context.read<NavigationController>().setIndex,
      ),
    );
  }
}
