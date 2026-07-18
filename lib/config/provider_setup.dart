import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/attendance_controller.dart';
import '../controllers/auth_controller.dart';
import '../controllers/home_controller.dart';
import '../controllers/location_controller.dart';
import '../controllers/navigation_controller.dart';
import '../controllers/profile_controller.dart';
import '../controllers/settings_controller.dart';
import '../controllers/leave_request_controller.dart';
import '../services/mock_attendance_service.dart';
import '../services/mock_auth_service.dart';
import '../services/mock_leave_service.dart';
import '../services/mock_location_service.dart';
import '../services/mock_profile_service.dart';

Widget buildAppProviders(Widget child) {
  final attendanceService = MockAttendanceService();
  final leaveService = MockLeaveService();
  final profileService = MockProfileService();
  final authService = MockAuthService(profileService: profileService);

  return MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => AuthController(authService)),
      ChangeNotifierProvider(create: (_) => NavigationController()),
      ChangeNotifierProvider(create: (_) => HomeController(attendanceService)),
      ChangeNotifierProvider(
        create: (_) => AttendanceController(attendanceService),
      ),
      ChangeNotifierProvider(
        create: (_) => LeaveRequestController(leaveService),
      ),
      ChangeNotifierProvider(create: (_) => ProfileController(profileService)),
      ChangeNotifierProvider(create: (_) => SettingsController()),
      ChangeNotifierProvider(
        create: (_) => LocationController(MockLocationService()),
      ),
    ],
    child: child,
  );
}
