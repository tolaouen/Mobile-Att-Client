import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/enums/request_type.dart';
import '../../../core/widgets/app_card.dart';

class RequestTypeSelector extends StatelessWidget {
  const RequestTypeSelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final RequestType value;
  final ValueChanged<RequestType> onChanged;

  @override
  Widget build(BuildContext context) {
    final items = {
      RequestType.leave: 'Request Leave',
      RequestType.attendanceCorrection: 'Attendance Correction',
      RequestType.overtime: 'Overtime Request',
      RequestType.mission: 'Mission Request',
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Request type:', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        SizedBox(
          height: 132,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final type = items.keys.elementAt(index);
              return InkWell(
                onTap: () => onChanged(type),
                borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
                child: AppCard(
                  padding: const EdgeInsets.all(AppSizes.xl),
                  child: SizedBox(
                    width: 210,
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: AppColors.lightBlue,
                          child: const Icon(Icons.calendar_month_rounded),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            items[type]!,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        Icon(
                          type == value
                              ? Icons.radio_button_checked_rounded
                              : Icons.radio_button_off_rounded,
                          color: type == value
                              ? AppColors.primaryBlue
                              : AppColors.secondaryText,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemCount: items.length,
          ),
        ),
      ],
    );
  }
}
