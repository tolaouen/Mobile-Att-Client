import 'package:flutter/material.dart';

import '../../attendance/widgets/attendance_filter_card.dart';

class RequestFilterCard extends StatelessWidget {
  const RequestFilterCard({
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
    return AttendanceFilterCard(
      selectedMonth: selectedMonth,
      selectedYear: selectedYear,
      onMonthSelected: onMonthSelected,
      onYearSelected: onYearSelected,
    );
  }
}
