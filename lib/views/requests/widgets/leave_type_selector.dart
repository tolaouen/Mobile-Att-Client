import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/enums/leave_type.dart';
import '../../../models/leave_type_model.dart';

class LeaveTypeSelector extends StatelessWidget {
  const LeaveTypeSelector({
    super.key,
    required this.leaveTypes,
    required this.selectedType,
    required this.onChanged,
  });

  final List<LeaveTypeModel> leaveTypes;
  final LeaveType? selectedType;
  final ValueChanged<LeaveType> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Leave Type', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        SizedBox(
          height: 170,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: leaveTypes.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final item = leaveTypes[index];
              final mappedType = LeaveType.values[index];
              final selected = selectedType == mappedType;
              return InkWell(
                onTap: () => onChanged(mappedType),
                child: Container(
                  width: 220,
                  padding: const EdgeInsets.all(AppSizes.xl),
                  decoration: BoxDecoration(
                    color: selected ? AppColors.lightBlue : Colors.white,
                    borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
                    border: Border.all(
                      color: selected
                          ? AppColors.primaryBlue
                          : AppColors.border,
                      width: selected ? 2 : 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: AppColors.lightBlue,
                            child: Icon(
                              index == 1
                                  ? Icons.auto_awesome_rounded
                                  : Icons.calendar_today_rounded,
                            ),
                          ),
                          const Spacer(),
                          Icon(
                            selected
                                ? Icons.radio_button_checked_rounded
                                : Icons.radio_button_off_rounded,
                            color: selected
                                ? AppColors.primaryBlue
                                : AppColors.secondaryText,
                          ),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        item.name,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
