import 'package:flutter/material.dart';

import '../../../core/widgets/app_empty_state.dart';

class RequestEmptyState extends StatelessWidget {
  const RequestEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppEmptyState(
      title: 'No leave requests',
      subtitle: 'Leave requests will appear here.',
      icon: Icons.assignment_late_outlined,
    );
  }
}
