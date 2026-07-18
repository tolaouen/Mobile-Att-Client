import '../../../core/widgets/app_empty_state.dart';
import 'package:flutter/material.dart';

class AttendanceEmptyState extends StatelessWidget {
  const AttendanceEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppEmptyState(
      title: 'No attendance records',
      subtitle: 'Records will appear here after check-in.',
      icon: Icons.event_busy_rounded,
    );
  }
}
