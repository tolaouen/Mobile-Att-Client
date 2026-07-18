import '../core/enums/attendance_status.dart';
import '../models/attendance_model.dart';

final List<AttendanceModel> mockAttendanceRecords = [
  AttendanceModel(
    id: 1,
    employeeId: 1,
    attendanceDate: DateTime(2026, 7, 14),
    checkInTime: DateTime(2026, 7, 14, 8, 2),
    checkOutTime: DateTime(2026, 7, 14, 17, 10),
    workingMinutes: 548,
    status: AttendanceStatus.present,
    lateMinutes: 2,
    note: '',
  ),
  AttendanceModel(
    id: 2,
    employeeId: 1,
    attendanceDate: DateTime(2026, 7, 15),
    checkInTime: DateTime(2026, 7, 15, 8, 15),
    checkOutTime: DateTime(2026, 7, 15, 17, 0),
    workingMinutes: 525,
    status: AttendanceStatus.late,
    lateMinutes: 15,
    note: 'Traffic delay',
  ),
  AttendanceModel(
    id: 3,
    employeeId: 1,
    attendanceDate: DateTime(2026, 7, 16),
    checkInTime: DateTime(2026, 7, 16, 7, 55),
    checkOutTime: DateTime(2026, 7, 16, 17, 20),
    workingMinutes: 565,
    status: AttendanceStatus.present,
    lateMinutes: 0,
    note: '',
  ),
];
