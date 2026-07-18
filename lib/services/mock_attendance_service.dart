import '../core/constants/mock_config.dart';
import '../core/enums/attendance_status.dart';
import '../mock/mock_attendance_records.dart';
import '../models/attendance_model.dart';

class MockAttendanceService {
  final List<AttendanceModel> _records = [...mockAttendanceRecords];

  Future<AttendanceModel?> getTodayAttendance() async {
    await Future.delayed(MockConfig.simulatedDelay);
    final now = DateTime.now();
    try {
      return _records.firstWhere(
        (item) =>
            item.attendanceDate.year == now.year &&
            item.attendanceDate.month == now.month &&
            item.attendanceDate.day == now.day,
      );
    } catch (_) {
      return null;
    }
  }

  Future<AttendanceModel> checkIn() async {
    await Future.delayed(MockConfig.simulatedDelay);
    final now = DateTime.now();
    final today = await getTodayAttendance();
    if (today?.checkInTime != null) {
      throw Exception('You have already checked in today');
    }
    final lateMinutes = now.hour > 8 || (now.hour == 8 && now.minute > 0)
        ? ((now.hour - 8) * 60) + now.minute
        : 0;
    final record =
        (today ??
                AttendanceModel(
                  id: _records.isEmpty ? 1 : _records.last.id + 1,
                  employeeId: 1,
                  attendanceDate: DateTime(now.year, now.month, now.day),
                  status: AttendanceStatus.checkedIn,
                  note: '',
                ))
            .copyWith(
              checkInTime: now,
              status: lateMinutes > 0
                  ? AttendanceStatus.late
                  : AttendanceStatus.checkedIn,
              lateMinutes: lateMinutes,
            );
    _upsert(record);
    return record;
  }

  Future<AttendanceModel> checkOut() async {
    await Future.delayed(MockConfig.simulatedDelay);
    final now = DateTime.now();
    final today = await getTodayAttendance();
    if (today == null || today.checkInTime == null) {
      throw Exception('Check in first before checking out');
    }
    if (today.checkOutTime != null) {
      throw Exception('You have already checked out today');
    }
    final record = today.copyWith(
      checkOutTime: now,
      workingMinutes: now.difference(today.checkInTime!).inMinutes,
      status: AttendanceStatus.checkedOut,
    );
    _upsert(record);
    return record;
  }

  Future<List<AttendanceModel>> getAttendanceRecords({
    required int month,
    required int year,
  }) async {
    await Future.delayed(MockConfig.simulatedDelay);
    final result =
        _records
            .where(
              (item) =>
                  item.attendanceDate.month == month &&
                  item.attendanceDate.year == year,
            )
            .toList()
          ..sort((a, b) => b.attendanceDate.compareTo(a.attendanceDate));
    return result;
  }

  Future<AttendanceModel?> getAttendanceById(int id) async {
    await Future.delayed(MockConfig.simulatedDelay);
    try {
      return _records.firstWhere((item) => item.id == id);
    } catch (_) {
      return null;
    }
  }

  void _upsert(AttendanceModel record) {
    final index = _records.indexWhere((item) => item.id == record.id);
    if (index == -1) {
      _records.add(record);
    } else {
      _records[index] = record;
    }
  }
}
