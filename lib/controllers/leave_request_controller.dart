import 'package:flutter/material.dart';

import '../core/enums/leave_status.dart';
import '../core/enums/leave_type.dart';
import '../core/enums/request_type.dart';
import '../models/leave_request_model.dart';
import '../models/leave_type_model.dart';
import '../services/mock_leave_service.dart';

class LeaveRequestController extends ChangeNotifier {
  LeaveRequestController(this._service);

  final MockLeaveService _service;
  bool _isLoading = false;
  String? _errorMessage;
  List<LeaveRequestModel> _requests = [];
  List<LeaveTypeModel> _leaveTypes = [];
  int _selectedMonth = DateTime.now().month;
  int _selectedYear = DateTime.now().year;
  RequestType _requestType = RequestType.leave;
  LeaveType? _selectedLeaveType = LeaveType.annual;
  bool _isHalfDay = false;
  String? _halfDayPeriod = 'Morning';
  DateTime? _startDate = DateTime.now();
  DateTime? _endDate = DateTime.now();
  String _attachmentName = '';

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<LeaveRequestModel> get requests => List.unmodifiable(_requests);
  List<LeaveTypeModel> get leaveTypes => List.unmodifiable(_leaveTypes);
  int get selectedMonth => _selectedMonth;
  int get selectedYear => _selectedYear;
  RequestType get requestType => _requestType;
  LeaveType? get selectedLeaveType => _selectedLeaveType;
  bool get isHalfDay => _isHalfDay;
  String? get halfDayPeriod => _halfDayPeriod;
  DateTime? get startDate => _startDate;
  DateTime? get endDate => _endDate;
  String get attachmentName => _attachmentName;

  Future<void> initialize() async {
    await Future.wait([loadRequests(), loadLeaveTypes()]);
  }

  Future<void> loadRequests() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      _requests = await _service.getLeaveRequests(
        month: _selectedMonth,
        year: _selectedYear,
      );
    } catch (error) {
      _errorMessage = error.toString().replaceFirst('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadLeaveTypes() async {
    _leaveTypes = await _service.getLeaveTypes();
    notifyListeners();
  }

  void setMonth(int month) {
    _selectedMonth = month;
    loadRequests();
  }

  void setYear(int year) {
    _selectedYear = year;
    loadRequests();
  }

  void setRequestType(RequestType value) {
    _requestType = value;
    notifyListeners();
  }

  void setLeaveType(LeaveType value) {
    _selectedLeaveType = value;
    notifyListeners();
  }

  void setHalfDay(bool value) {
    _isHalfDay = value;
    notifyListeners();
  }

  void setHalfDayPeriod(String value) {
    _halfDayPeriod = value;
    notifyListeners();
  }

  void setStartDate(DateTime value) {
    _startDate = value;
    if (_endDate != null && _endDate!.isBefore(value)) {
      _endDate = value;
    }
    notifyListeners();
  }

  void setEndDate(DateTime value) {
    _endDate = value;
    notifyListeners();
  }

  void setAttachmentName(String value) {
    _attachmentName = value;
    notifyListeners();
  }

  Future<bool> submitRequest({required String reason}) async {
    if (_startDate == null || _endDate == null) {
      _errorMessage = 'Start date and end date are required';
      notifyListeners();
      return false;
    }
    if (_endDate!.isBefore(_startDate!)) {
      _errorMessage = 'End date cannot be before start date';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      final totalDays = _isHalfDay
          ? 0.5
          : _endDate!.difference(_startDate!).inDays + 1.0;
      await _service.createLeaveRequest(
        LeaveRequestModel(
          id: 0,
          employeeId: 1,
          requestType: _requestType,
          leaveType: _selectedLeaveType,
          startDate: _startDate!,
          endDate: _endDate!,
          isHalfDay: _isHalfDay,
          halfDayPeriod: _isHalfDay ? _halfDayPeriod : null,
          totalDays: totalDays,
          reason: reason,
          attachmentName: _attachmentName.isEmpty ? null : _attachmentName,
          status: LeaveStatus.pending,
          rejectionReason: null,
          createdAt: DateTime.now(),
        ),
      );
      await loadRequests();
      resetForm(notify: false);
      return true;
    } catch (error) {
      _errorMessage = error.toString().replaceFirst('Exception: ', '');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void resetForm({bool notify = true}) {
    _requestType = RequestType.leave;
    _selectedLeaveType = LeaveType.annual;
    _isHalfDay = false;
    _halfDayPeriod = 'Morning';
    _startDate = DateTime.now();
    _endDate = DateTime.now();
    _attachmentName = '';
    _errorMessage = null;
    if (notify) {
      notifyListeners();
    }
  }
}
