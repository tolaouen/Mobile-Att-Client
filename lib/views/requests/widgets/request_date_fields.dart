import 'package:flutter/material.dart';

import '../../../core/utils/date_formatter.dart';
import '../../../core/widgets/app_text_field.dart';

class RequestDateFields extends StatelessWidget {
  const RequestDateFields({
    super.key,
    required this.startDate,
    required this.endDate,
    required this.onStartTap,
    required this.onEndTap,
  });

  final DateTime? startDate;
  final DateTime? endDate;
  final VoidCallback onStartTap;
  final VoidCallback onEndTap;

  @override
  Widget build(BuildContext context) {
    final startController = TextEditingController(
      text: startDate == null ? '' : DateFormatter.shortDate(startDate!),
    );
    final endController = TextEditingController(
      text: endDate == null ? '' : DateFormatter.shortDate(endDate!),
    );
    return Row(
      children: [
        Expanded(
          child: AppTextField(
            controller: startController,
            label: 'Start Date',
            readOnly: true,
            prefixIcon: Icons.calendar_today_rounded,
            onTap: onStartTap,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: AppTextField(
            controller: endController,
            label: 'End Date',
            readOnly: true,
            prefixIcon: Icons.calendar_today_rounded,
            onTap: onEndTap,
          ),
        ),
      ],
    );
  }
}
