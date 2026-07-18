import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/app_routes.dart';
import '../../controllers/leave_request_controller.dart';
import '../../controllers/profile_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/utils/greeting_helper.dart';
import '../../core/widgets/app_error_view.dart';
import '../../core/widgets/app_loading.dart';
import '../home/widgets/greeting_header.dart';
import 'widgets/request_card.dart';
import 'widgets/request_empty_state.dart';
import 'widgets/request_filter_card.dart';

class RequestListScreen extends StatefulWidget {
  const RequestListScreen({super.key});

  @override
  State<RequestListScreen> createState() => _RequestListScreenState();
}

class _RequestListScreenState extends State<RequestListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LeaveRequestController>().initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<LeaveRequestController>();
    final user = context.watch<ProfileController>().user;
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
        onPressed: () => Navigator.pushNamed(context, AppRoutes.createRequest),
        child: const Icon(Icons.add_rounded, size: 34),
      ),
      body: Column(
        children: [
          GreetingHeader(
            greeting: GreetingHelper.getGreeting(),
            name: user?.name ?? 'Employee',
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(AppSizes.xl),
              children: [
                RequestFilterCard(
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
                      onRetry: controller.loadRequests,
                    ),
                  )
                else if (controller.requests.isEmpty)
                  const SizedBox(height: 340, child: RequestEmptyState())
                else
                  ...controller.requests.map(
                    (item) => RequestCard(
                      request: item,
                      onTap: () =>
                          Navigator.pushNamed(context, AppRoutes.requestDetail),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
