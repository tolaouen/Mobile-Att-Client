import '../core/enums/leave_status.dart';
import '../core/enums/leave_type.dart';
import '../core/enums/request_type.dart';
import '../models/leave_request_model.dart';

final List<LeaveRequestModel> mockLeaveRequests = [
  LeaveRequestModel(
    id: 1,
    employeeId: 1,
    requestType: RequestType.leave,
    leaveType: LeaveType.annual,
    startDate: DateTime(2026, 7, 20),
    endDate: DateTime(2026, 7, 21),
    isHalfDay: false,
    halfDayPeriod: null,
    totalDays: 2,
    reason: 'Family event',
    attachmentName: null,
    status: LeaveStatus.pending,
    rejectionReason: null,
    createdAt: DateTime(2026, 7, 18),
  ),
  LeaveRequestModel(
    id: 2,
    employeeId: 1,
    requestType: RequestType.leave,
    leaveType: LeaveType.sick,
    startDate: DateTime(2026, 6, 10),
    endDate: DateTime(2026, 6, 10),
    isHalfDay: false,
    halfDayPeriod: null,
    totalDays: 1,
    reason: 'Medical appointment',
    attachmentName: 'medical-note.pdf',
    status: LeaveStatus.approved,
    rejectionReason: null,
    createdAt: DateTime(2026, 6, 9),
  ),
];
