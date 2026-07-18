import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/leave_request_controller.dart';
import '../../controllers/profile_controller.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/utils/greeting_helper.dart';
import '../../core/utils/validators.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_text_field.dart';
import '../home/widgets/greeting_header.dart';
import 'widgets/attachment_picker.dart';
import 'widgets/half_day_switch.dart';
import 'widgets/leave_type_selector.dart';
import 'widgets/request_date_fields.dart';
import 'widgets/request_type_selector.dart';

class CreateRequestScreen extends StatefulWidget {
  const CreateRequestScreen({super.key});

  @override
  State<CreateRequestScreen> createState() => _CreateRequestScreenState();
}

class _CreateRequestScreenState extends State<CreateRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  final _reasonController = TextEditingController();

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  Future<void> _pickDate({
    required DateTime? initialDate,
    required ValueChanged<DateTime> onSelected,
  }) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime(2026, 7, 18),
      firstDate: DateTime(2025),
      lastDate: DateTime(2027, 12, 31),
    );
    if (picked != null) {
      onSelected(picked);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final controller = context.read<LeaveRequestController>();
    final success = await controller.submitRequest(
      reason: _reasonController.text.trim(),
    );
    if (!mounted) {
      return;
    }
    if (success) {
      _reasonController.clear();
      showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Success'),
          content: const Text('Leave request submitted successfully.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } else if (controller.errorMessage != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(controller.errorMessage!)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<LeaveRequestController>();
    final profile = context.watch<ProfileController>().user;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            GreetingHeader(
              greeting: GreetingHelper.getGreeting(),
              name: profile?.name ?? 'Employee',
              showBack: true,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSizes.xl),
                child: Form(
                  key: _formKey,
                  child: AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RequestTypeSelector(
                          value: controller.requestType,
                          onChanged: controller.setRequestType,
                        ),
                        const SizedBox(height: 24),
                        LeaveTypeSelector(
                          leaveTypes: controller.leaveTypes,
                          selectedType: controller.selectedLeaveType,
                          onChanged: controller.setLeaveType,
                        ),
                        const SizedBox(height: 24),
                        HalfDaySwitch(
                          value: controller.isHalfDay,
                          period: controller.halfDayPeriod,
                          onChanged: controller.setHalfDay,
                          onPeriodChanged: controller.setHalfDayPeriod,
                        ),
                        const SizedBox(height: 24),
                        RequestDateFields(
                          startDate: controller.startDate,
                          endDate: controller.endDate,
                          onStartTap: () => _pickDate(
                            initialDate: controller.startDate,
                            onSelected: controller.setStartDate,
                          ),
                          onEndTap: () => _pickDate(
                            initialDate: controller.endDate,
                            onSelected: controller.setEndDate,
                          ),
                        ),
                        const SizedBox(height: 24),
                        AppTextField(
                          controller: _reasonController,
                          label: 'Reason',
                          hintText: 'Enter Reason',
                          maxLines: 4,
                          validator: Validators.reason,
                        ),
                        const SizedBox(height: 24),
                        AttachmentPicker(
                          fileName: controller.attachmentName,
                          onPick: () => controller.setAttachmentName(
                            'mock-attachment.pdf',
                          ),
                        ),
                        const SizedBox(height: 24),
                        AppButton(
                          label: 'Submit Request',
                          onPressed: _submit,
                          isLoading: controller.isLoading,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
