import '../models/leave_type_model.dart';

final List<LeaveTypeModel> mockLeaveTypes = [
  const LeaveTypeModel(
    id: 1,
    name: 'Annual Leave',
    description: 'Planned vacation or personal time off',
    iconName: 'calendar',
    isActive: true,
  ),
  const LeaveTypeModel(
    id: 2,
    name: 'Special Leave',
    description: 'For personal or special occasions',
    iconName: 'sparkles',
    isActive: true,
  ),
  const LeaveTypeModel(
    id: 3,
    name: 'Sick Leave',
    description: 'Medical leave and recovery',
    iconName: 'medical',
    isActive: true,
  ),
  const LeaveTypeModel(
    id: 4,
    name: 'Unpaid Leave',
    description: 'Leave without pay',
    iconName: 'money_off',
    isActive: true,
  ),
  const LeaveTypeModel(
    id: 5,
    name: 'Personal Leave',
    description: 'Important personal matters',
    iconName: 'person',
    isActive: true,
  ),
];
