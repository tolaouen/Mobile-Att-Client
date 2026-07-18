import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/app_routes.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/profile_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/app_loading.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final auth = context.read<AuthController>();
      final loggedIn = await auth.restoreSession();
      if (!mounted) {
        return;
      }
      if (loggedIn) {
        await context.read<ProfileController>().loadProfile();
      }
      if (!mounted) {
        return;
      }
      Navigator.pushReplacementNamed(
        context,
        loggedIn ? AppRoutes.main : AppRoutes.login,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.primaryBlue,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.fingerprint_rounded, size: 72, color: Colors.white),
            SizedBox(height: 18),
            Text(
              'Employee Attendance',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 24),
            AppLoading(message: 'Preparing workspace...'),
          ],
        ),
      ),
    );
  }
}
