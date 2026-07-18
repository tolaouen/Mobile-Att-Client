import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/profile_controller.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/utils/greeting_helper.dart';
import '../../core/widgets/app_card.dart';
import '../home/widgets/greeting_header.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<ProfileController>().user;
    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            GreetingHeader(
              greeting: GreetingHelper.getGreeting(),
              name: user.name,
              showBack: true,
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(AppSizes.xl),
                children: [
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Employee Code: ${user.employeeCode}'),
                        const SizedBox(height: 12),
                        Text('Name: ${user.name}'),
                        const SizedBox(height: 12),
                        Text('Email: ${user.email}'),
                        const SizedBox(height: 12),
                        Text('Phone: ${user.phone}'),
                        const SizedBox(height: 12),
                        Text('Department: ${user.department}'),
                        const SizedBox(height: 12),
                        Text('Position: ${user.position}'),
                        const SizedBox(height: 12),
                        Text('Status: ${user.status}'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
