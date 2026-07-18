import 'package:flutter/material.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/utils/date_formatter.dart';
import 'attendance_time_card.dart';
import 'fingerprint_button.dart';

class AttendanceCheckCard extends StatelessWidget {
  const AttendanceCheckCard({
    super.key,
    required this.checkInTime,
    required this.checkOutTime,
    required this.isLoading,
    required this.onTap,
    required this.hintText,
  });

  final DateTime? checkInTime;
  final DateTime? checkOutTime;
  final bool isLoading;
  final VoidCallback onTap;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.xl),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0B57A4), Color(0xFF0E78C7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22234866),
            blurRadius: 22,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  DateFormatter.fullDate(DateTime.now()),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Icon(
                  Icons.calendar_month_rounded,
                  color: Colors.white,
                  size: 36,
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          FingerprintButton(onTap: onTap, isLoading: isLoading),
          const SizedBox(height: 20),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: Text(
              hintText,
              key: ValueKey(hintText),
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(height: 28),
          Row(
            children: [
              AttendanceTimeCard(
                label: 'Check In',
                time: DateFormatter.time(checkInTime),
              ),
              const SizedBox(width: AppSizes.lg),
              AttendanceTimeCard(
                label: 'Check Out',
                time: DateFormatter.time(checkOutTime),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
