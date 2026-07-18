import '../core/enums/leave_status.dart';
import '../core/enums/leave_type.dart';
import '../core/enums/request_type.dart';

class LeaveRequestModel {
  const LeaveRequestModel({
    required this.id,
    required this.employeeId,
    required this.requestType,
    this.leaveType,
    required this.startDate,
    required this.endDate,
    required this.isHalfDay,
    this.halfDayPeriod,
    required this.totalDays,
    required this.reason,
    this.attachmentName,
    required this.status,
    this.rejectionReason,
    required this.createdAt,
  });

  final int id;
  final int employeeId;
  final RequestType requestType;
  final LeaveType? leaveType;
  final DateTime startDate;
  final DateTime endDate;
  final bool isHalfDay;
  final String? halfDayPeriod;
  final double totalDays;
  final String reason;
  final String? attachmentName;
  final LeaveStatus status;
  final String? rejectionReason;
  final DateTime createdAt;

  LeaveRequestModel copyWith({
    int? id,
    int? employeeId,
    RequestType? requestType,
    LeaveType? leaveType,
    DateTime? startDate,
    DateTime? endDate,
    bool? isHalfDay,
    String? halfDayPeriod,
    double? totalDays,
    String? reason,
    String? attachmentName,
    LeaveStatus? status,
    String? rejectionReason,
    DateTime? createdAt,
  }) {
    return LeaveRequestModel(
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      requestType: requestType ?? this.requestType,
      leaveType: leaveType ?? this.leaveType,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isHalfDay: isHalfDay ?? this.isHalfDay,
      halfDayPeriod: halfDayPeriod ?? this.halfDayPeriod,
      totalDays: totalDays ?? this.totalDays,
      reason: reason ?? this.reason,
      attachmentName: attachmentName ?? this.attachmentName,
      status: status ?? this.status,
      rejectionReason: rejectionReason ?? this.rejectionReason,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'employeeId': employeeId,
    'requestType': requestType.name,
    'leaveType': leaveType?.name,
    'startDate': startDate.toIso8601String(),
    'endDate': endDate.toIso8601String(),
    'isHalfDay': isHalfDay,
    'halfDayPeriod': halfDayPeriod,
    'totalDays': totalDays,
    'reason': reason,
    'attachmentName': attachmentName,
    'status': status.name,
    'rejectionReason': rejectionReason,
    'createdAt': createdAt.toIso8601String(),
  };

  factory LeaveRequestModel.fromMap(Map<String, dynamic> map) {
    return LeaveRequestModel(
      id: map['id'] as int? ?? 0,
      employeeId: map['employeeId'] as int? ?? 0,
      requestType: RequestType.values.firstWhere(
        (value) => value.name == map['requestType'],
        orElse: () => RequestType.leave,
      ),
      leaveType: map['leaveType'] == null
          ? null
          : LeaveType.values.firstWhere(
              (value) => value.name == map['leaveType'],
              orElse: () => LeaveType.annual,
            ),
      startDate:
          DateTime.tryParse(map['startDate'] as String? ?? '') ??
          DateTime.now(),
      endDate:
          DateTime.tryParse(map['endDate'] as String? ?? '') ?? DateTime.now(),
      isHalfDay: map['isHalfDay'] as bool? ?? false,
      halfDayPeriod: map['halfDayPeriod'] as String?,
      totalDays: (map['totalDays'] as num?)?.toDouble() ?? 0,
      reason: map['reason'] as String? ?? '',
      attachmentName: map['attachmentName'] as String?,
      status: LeaveStatus.values.firstWhere(
        (value) => value.name == map['status'],
        orElse: () => LeaveStatus.pending,
      ),
      rejectionReason: map['rejectionReason'] as String?,
      createdAt:
          DateTime.tryParse(map['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}
