import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/app_routes.dart';
import '../../controllers/attendance_controller.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/home_controller.dart';
import '../../controllers/location_controller.dart';
import '../../controllers/navigation_controller.dart';
import '../../controllers/profile_controller.dart';
import '../../controllers/settings_controller.dart';
import '../../controllers/leave_request_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/utils/greeting_helper.dart';
import '../../core/widgets/app_dialog.dart';
import '../../core/widgets/app_loading.dart';
import '../../core/widgets/confirm_dialog.dart';
import '../home/widgets/greeting_header.dart';
import 'widgets/logout_button.dart';
import 'widgets/profile_summary_card.dart';
import 'widgets/settings_section.dart';
import 'widgets/settings_tile.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<ProfileController>().loadProfile();
      if (!mounted) {
        return;
      }
      await context.read<LocationController>().load();
    });
  }

  Future<void> _logout() async {
    await showAppDialog<void>(
      context: context,
      child: ConfirmDialog(
        title: 'Log out',
        message: 'Are you sure you want to log out?',
        confirmLabel: 'Log out',
        onConfirm: () async {
          final auth = context.read<AuthController>();
          final home = context.read<HomeController>();
          final attendance = context.read<AttendanceController>();
          final leaveRequest = context.read<LeaveRequestController>();
          final profile = context.read<ProfileController>();
          final location = context.read<LocationController>();
          final navigation = context.read<NavigationController>();
          final settings = context.read<SettingsController>();
          final navigator = Navigator.of(context);

          await auth.logout();
          home.reset();
          attendance.reset();
          leaveRequest.resetForm();
          profile.reset();
          location.reset();
          navigation.reset();
          settings.reset();
          if (!mounted) {
            return;
          }
          navigator.pushNamedAndRemoveUntil(AppRoutes.login, (_) => false);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profileController = context.watch<ProfileController>();
    final locationController = context.watch<LocationController>();
    final user = profileController.user;

    if (profileController.isLoading && user == null) {
      return const Scaffold(body: AppLoading());
    }

    return Column(
      children: [
        GreetingHeader(
          greeting: GreetingHelper.getGreeting(),
          name: user?.name ?? 'Employee',
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(AppSizes.xl),
            children: [
              if (user != null)
                ProfileSummaryCard(
                  user: user,
                  onTap: () => Navigator.pushNamed(context, AppRoutes.profile),
                ),
              const SizedBox(height: 24),
              SettingsSection(
                title: 'General',
                children: [
                  SettingsTile(
                    icon: Icons.location_on_outlined,
                    title: 'Location',
                    subtitle: locationController.enabled
                        ? 'Enabled'
                        : 'Disabled',
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                            color: locationController.enabled
                                ? AppColors.activeGreen
                                : AppColors.secondaryText,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Switch(
                          value: locationController.enabled,
                          onChanged: locationController.setEnabled,
                        ),
                      ],
                    ),
                  ),
                  SettingsTile(
                    icon: Icons.lock_outline_rounded,
                    title: 'Change Password',
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.changePassword),
                  ),
                  SettingsTile(
                    icon: Icons.link_rounded,
                    title: 'Link Telegram',
                    subtitle: profileController.telegramLinked
                        ? 'Linked'
                        : 'Not Linked',
                    showDivider: false,
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.linkTelegram),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              LogoutButton(onPressed: _logout),
            ],
          ),
        ),
      ],
    );
  }
}
