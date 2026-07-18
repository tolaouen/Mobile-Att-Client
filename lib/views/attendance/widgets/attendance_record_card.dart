import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/utils/duration_helper.dart';
import '../../../models/attendance_model.dart';

class AttendanceRecordCard extends StatelessWidget {
  const AttendanceRecordCard({super.key, required this.record, this.onTap});

  final AttendanceModel record;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        DateFormatter.date(record.attendanceDate),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        DateFormatter.day(record.attendanceDate),
                        style: const TextStyle(color: AppColors.secondaryText),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: record.lateMinutes != null && record.lateMinutes! > 0
                        ? AppColors.warning.withValues(alpha: 0.12)
                        : AppColors.paleGreen,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    record.status.name.toUpperCase(),
                    style: TextStyle(
                      color:
                          record.lateMinutes != null && record.lateMinutes! > 0
                          ? AppColors.warning
                          : AppColors.activeGreen,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Check In: ${DateFormatter.time(record.checkInTime)}',
                  ),
                ),
                Expanded(
                  child: Text(
                    'Check Out: ${DateFormatter.time(record.checkOutTime)}',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'Working Hours: ${DurationHelper.fromMinutes(record.workingMinutes)}',
            ),
            const SizedBox(height: 6),
            Text('Late Minutes: ${record.lateMinutes ?? 0}'),
          ],
        ),
      ),
    );
  }
}
