import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/app_routes.dart';
import '../../controllers/attendance_controller.dart';
import '../../controllers/profile_controller.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/utils/greeting_helper.dart';
import '../../core/widgets/app_error_view.dart';
import '../../core/widgets/app_loading.dart';
import '../home/widgets/greeting_header.dart';
import 'widgets/attendance_empty_state.dart';
import 'widgets/attendance_filter_card.dart';
import 'widgets/attendance_record_card.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AttendanceController>().loadAttendance();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<AttendanceController>();
    final user = context.watch<ProfileController>().user;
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
              AttendanceFilterCard(
                selectedMonth: controller.selectedMonth,
                selectedYear: controller.selectedYear,
                onMonthSelected: controller.setMonth,
                onYearSelected: controller.setYear,
              ),
              const SizedBox(height: AppSizes.xl),
              if (controller.isLoading)
                const SizedBox(height: 280, child: AppLoading())
              else if (controller.errorMessage != null)
                SizedBox(
                  height: 280,
                  child: AppErrorView(
                    message: controller.errorMessage!,
                    onRetry: controller.loadAttendance,
                  ),
                )
              else if (controller.records.isEmpty)
                const SizedBox(height: 320, child: AttendanceEmptyState())
              else
                ...controller.records.map(
                  (record) => AttendanceRecordCard(
                    record: record,
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.attendanceDetail,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
