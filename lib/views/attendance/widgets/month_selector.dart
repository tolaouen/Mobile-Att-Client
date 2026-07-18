import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';

class MonthSelector extends StatelessWidget {
  const MonthSelector({
    super.key,
    required this.selectedMonth,
    required this.onSelected,
  });

  final int selectedMonth;
  final ValueChanged<int> onSelected;

  static const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: months.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final month = index + 1;
          final selected = selectedMonth == month;
          return InkWell(
            borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
            onTap: () => onSelected(month),
            child: Container(
              width: 100,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected ? AppColors.primaryBlue : Colors.white,
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
              ),
              child: Text(
                months[index],
                style: TextStyle(
                  color: selected ? Colors.white : AppColors.darkText,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
