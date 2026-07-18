import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_button.dart';

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return AppButton(
      label: 'Log out',
      icon: Icons.logout_rounded,
      onPressed: onPressed,
      backgroundColor: Colors.white,
      foregroundColor: AppColors.error,
    );
  }
}
