import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/enums/leave_status.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../models/leave_request_model.dart';

class RequestCard extends StatelessWidget {
  const RequestCard({super.key, required this.request, this.onTap});

  final LeaveRequestModel request;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = switch (request.status) {
      LeaveStatus.pending => (
        AppColors.warning,
        AppColors.warning.withValues(alpha: 0.12),
      ),
      LeaveStatus.approved => (AppColors.activeGreen, AppColors.paleGreen),
      LeaveStatus.rejected => (
        AppColors.error,
        AppColors.error.withValues(alpha: 0.10),
      ),
      LeaveStatus.cancelled => (AppColors.secondaryText, AppColors.pill),
    };

    return InkWell(
      borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSizes.lg),
        padding: const EdgeInsets.all(AppSizes.xl),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    request.leaveType?.name.toUpperCase() ??
                        request.requestType.name.toUpperCase(),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: colors.$2,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    request.status.name.toUpperCase(),
                    style: TextStyle(
                      color: colors.$1,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '${DateFormatter.shortDate(request.startDate)} - ${DateFormatter.shortDate(request.endDate)}',
            ),
            const SizedBox(height: 6),
            Text('Total Days: ${request.totalDays}'),
            const SizedBox(height: 6),
            Text('Reason: ${request.reason}'),
            const SizedBox(height: 6),
            Text('Created: ${DateFormatter.created(request.createdAt)}'),
          ],
        ),
      ),
    );
  }
}
