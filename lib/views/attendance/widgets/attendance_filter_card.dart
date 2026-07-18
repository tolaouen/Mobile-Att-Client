import 'package:flutter/material.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/widgets/app_card.dart';
import 'month_selector.dart';
import 'year_selector.dart';

class AttendanceFilterCard extends StatelessWidget {
  const AttendanceFilterCard({
    super.key,
    required this.selectedMonth,
    required this.selectedYear,
    required this.onMonthSelected,
    required this.onYearSelected,
  });

  final int selectedMonth;
  final int selectedYear;
  final ValueChanged<int> onMonthSelected;
  final ValueChanged<int> onYearSelected;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 24,
                backgroundColor: Color(0xFFE9F6FF),
                child: Icon(Icons.calendar_today_rounded),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  DateFormatter.date(DateTime(selectedYear, selectedMonth, 19)),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.tune_rounded),
              ),
              YearSelector(
                selectedYear: selectedYear,
                onChanged: onYearSelected,
              ),
            ],
          ),
          const SizedBox(height: AppSizes.xl),
          MonthSelector(
            selectedMonth: selectedMonth,
            onSelected: onMonthSelected,
          ),
        ],
      ),
    );
  }
}
