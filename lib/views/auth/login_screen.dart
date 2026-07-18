import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import 'widgets/login_form.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppSizes.xl),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 40,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(AppSizes.xxl),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [AppColors.darkBlue, AppColors.primaryBlue],
                        ),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(AppSizes.headerRadius),
                          bottomRight: Radius.circular(AppSizes.headerRadius),
                        ),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.fingerprint_rounded,
                            size: 56,
                            color: Colors.white,
                          ),
                          SizedBox(height: 24),
                          Text(
                            'Employee Attendance',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Sign in to manage check-ins, history, and leave requests.',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    const LoginForm(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
