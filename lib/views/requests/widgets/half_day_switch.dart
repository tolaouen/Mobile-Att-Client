import 'package:flutter/material.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/widgets/app_card.dart';

class HalfDaySwitch extends StatelessWidget {
  const HalfDaySwitch({
    super.key,
    required this.value,
    required this.period,
    required this.onChanged,
    required this.onPeriodChanged,
  });

  final bool value;
  final String? period;
  final ValueChanged<bool> onChanged;
  final ValueChanged<String> onPeriodChanged;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          Row(
            children: [
              Switch(value: value, onChanged: onChanged),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Request Leave half-day',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              const Icon(Icons.info_outline_rounded),
            ],
          ),
          if (value) ...[
            const SizedBox(height: AppSizes.md),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'Morning', label: Text('Morning')),
                ButtonSegment(value: 'Afternoon', label: Text('Afternoon')),
              ],
              selected: {period ?? 'Morning'},
              onSelectionChanged: (selection) =>
                  onPeriodChanged(selection.first),
            ),
          ],
        ],
      ),
    );
  }
}
