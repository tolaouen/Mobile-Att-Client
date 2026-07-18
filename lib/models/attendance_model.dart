import '../core/enums/attendance_status.dart';

class AttendanceModel {
  const AttendanceModel({
    required this.id,
    required this.employeeId,
    required this.attendanceDate,
    this.checkInTime,
    this.checkOutTime,
    this.checkInLatitude,
    this.checkInLongitude,
    this.checkOutLatitude,
    this.checkOutLongitude,
    this.workingMinutes,
    required this.status,
    this.lateMinutes,
    required this.note,
  });

  final int id;
  final int employeeId;
  final DateTime attendanceDate;
  final DateTime? checkInTime;
  final DateTime? checkOutTime;
  final double? checkInLatitude;
  final double? checkInLongitude;
  final double? checkOutLatitude;
  final double? checkOutLongitude;
  final int? workingMinutes;
  final AttendanceStatus status;
  final int? lateMinutes;
  final String note;

  AttendanceModel copyWith({
    int? id,
    int? employeeId,
    DateTime? attendanceDate,
    DateTime? checkInTime,
    DateTime? checkOutTime,
    double? checkInLatitude,
    double? checkInLongitude,
    double? checkOutLatitude,
    double? checkOutLongitude,
    int? workingMinutes,
    AttendanceStatus? status,
    int? lateMinutes,
    String? note,
  }) {
    return AttendanceModel(
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      attendanceDate: attendanceDate ?? this.attendanceDate,
      checkInTime: checkInTime ?? this.checkInTime,
      checkOutTime: checkOutTime ?? this.checkOutTime,
      checkInLatitude: checkInLatitude ?? this.checkInLatitude,
      checkInLongitude: checkInLongitude ?? this.checkInLongitude,
      checkOutLatitude: checkOutLatitude ?? this.checkOutLatitude,
      checkOutLongitude: checkOutLongitude ?? this.checkOutLongitude,
      workingMinutes: workingMinutes ?? this.workingMinutes,
      status: status ?? this.status,
      lateMinutes: lateMinutes ?? this.lateMinutes,
      note: note ?? this.note,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'employeeId': employeeId,
    'attendanceDate': attendanceDate.toIso8601String(),
    'checkInTime': checkInTime?.toIso8601String(),
    'checkOutTime': checkOutTime?.toIso8601String(),
    'checkInLatitude': checkInLatitude,
    'checkInLongitude': checkInLongitude,
    'checkOutLatitude': checkOutLatitude,
    'checkOutLongitude': checkOutLongitude,
    'workingMinutes': workingMinutes,
    'status': status.name,
    'lateMinutes': lateMinutes,
    'note': note,
  };

  factory AttendanceModel.fromMap(Map<String, dynamic> map) {
    return AttendanceModel(
      id: map['id'] as int? ?? 0,
      employeeId: map['employeeId'] as int? ?? 0,
      attendanceDate:
          DateTime.tryParse(map['attendanceDate'] as String? ?? '') ??
          DateTime.now(),
      checkInTime: DateTime.tryParse(map['checkInTime'] as String? ?? ''),
      checkOutTime: DateTime.tryParse(map['checkOutTime'] as String? ?? ''),
      checkInLatitude: (map['checkInLatitude'] as num?)?.toDouble(),
      checkInLongitude: (map['checkInLongitude'] as num?)?.toDouble(),
      checkOutLatitude: (map['checkOutLatitude'] as num?)?.toDouble(),
      checkOutLongitude: (map['checkOutLongitude'] as num?)?.toDouble(),
      workingMinutes: map['workingMinutes'] as int?,
      status: AttendanceStatus.values.firstWhere(
        (value) => value.name == map['status'],
        orElse: () => AttendanceStatus.present,
      ),
      lateMinutes: map['lateMinutes'] as int?,
      note: map['note'] as String? ?? '',
    );
  }
}
