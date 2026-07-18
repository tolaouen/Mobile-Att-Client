import 'package:flutter/material.dart';

import '../views/attendance/attendance_detail_screen.dart';
import '../views/auth/forgot_password_screen.dart';
import '../views/auth/login_screen.dart';
import '../views/main/main_screen.dart';
import '../views/requests/create_request_screen.dart';
import '../views/requests/request_detail_screen.dart';
import '../views/settings/change_password_screen.dart';
import '../views/settings/link_telegram_screen.dart';
import '../views/settings/profile_screen.dart';
import '../views/settings/settings_screen.dart';
import '../views/splash/splash_screen.dart';

class AppRoutes {
  static const splash = '/';
  static const login = '/login';
  static const forgotPassword = '/forgot-password';
  static const main = '/main';
  static const settings = '/settings';
  static const profile = '/profile';
  static const changePassword = '/change-password';
  static const linkTelegram = '/link-telegram';
  static const createRequest = '/create-request';
  static const requestDetail = '/request-detail';
  static const attendanceDetail = '/attendance-detail';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return _page(const SplashScreen(), settings);
      case AppRoutes.login:
        return _page(const LoginScreen(), settings);
      case AppRoutes.forgotPassword:
        return _page(const ForgotPasswordScreen(), settings);
      case AppRoutes.main:
        return _page(const MainScreen(), settings);
      case AppRoutes.settings:
        return _page(const SettingsScreen(), settings);
      case AppRoutes.profile:
        return _page(const ProfileScreen(), settings);
      case AppRoutes.changePassword:
        return _page(const ChangePasswordScreen(), settings);
      case AppRoutes.linkTelegram:
        return _page(const LinkTelegramScreen(), settings);
      case AppRoutes.createRequest:
        return _page(const CreateRequestScreen(), settings);
      case AppRoutes.requestDetail:
        return _page(const RequestDetailScreen(), settings);
      case AppRoutes.attendanceDetail:
        return _page(const AttendanceDetailScreen(), settings);
      default:
        return _page(const SplashScreen(), settings);
    }
  }

  static MaterialPageRoute<dynamic> _page(
    Widget child,
    RouteSettings settings,
  ) {
    return MaterialPageRoute<void>(builder: (_) => child, settings: settings);
  }
}
