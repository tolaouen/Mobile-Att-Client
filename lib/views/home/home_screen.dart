import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/home_controller.dart';
import '../../controllers/profile_controller.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/utils/greeting_helper.dart';
import '../../core/widgets/app_error_view.dart';
import '../../core/widgets/app_loading.dart';
import 'widgets/attendance_check_card.dart';
import 'widgets/attendance_status_header.dart';
import 'widgets/greeting_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeController>().loadTodayAttendance();
    });
  }

  Future<void> _handleTap() async {
    final controller = context.read<HomeController>();
    try {
      await controller.handleAttendanceAction();
    } catch (_) {
      if (!mounted) {
        return;
      }
      final error = controller.errorMessage ?? 'Unable to update attendance';
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<ProfileController>().user;
    final controller = context.watch<HomeController>();
    final attendance = controller.todayAttendance;
    final statusText = attendance == null
        ? 'Not Checked In'
        : attendance.checkOutTime != null
        ? 'Checked Out'
        : 'Checked In';
    final hintText = controller.isLoading
        ? 'Processing attendance...'
        : attendance == null
        ? 'Tap to check in for today'
        : attendance.checkOutTime == null
        ? 'Tap to check out for today'
        : 'Attendance completed for today';

    return Column(
      children: [
        GreetingHeader(
          greeting: GreetingHelper.getGreeting(),
          name: profile?.name ?? 'Employee',
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: controller.loadTodayAttendance,
            child: ListView(
              padding: const EdgeInsets.all(AppSizes.xl),
              children: [
                AttendanceStatusHeader(statusText: statusText),
                const SizedBox(height: AppSizes.xl),
                if (controller.isLoading && attendance == null)
                  const SizedBox(height: 300, child: AppLoading())
                else if (controller.errorMessage != null && attendance == null)
                  SizedBox(
                    height: 300,
                    child: AppErrorView(
                      message: controller.errorMessage!,
                      onRetry: controller.loadTodayAttendance,
                    ),
                  )
                else
                  AttendanceCheckCard(
                    checkInTime: attendance?.checkInTime,
                    checkOutTime: attendance?.checkOutTime,
                    isLoading: controller.isLoading,
                    onTap: _handleTap,
                    hintText: hintText,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
