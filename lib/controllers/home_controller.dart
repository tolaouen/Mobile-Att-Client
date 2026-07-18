import 'package:flutter/material.dart';

import '../models/attendance_model.dart';
import '../services/mock_attendance_service.dart';

class HomeController extends ChangeNotifier {
  HomeController(this._service);

  final MockAttendanceService _service;

  bool _isLoading = false;
  String? _errorMessage;
  AttendanceModel? _todayAttendance;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  AttendanceModel? get todayAttendance => _todayAttendance;

  Future<void> loadTodayAttendance() async {
    _setLoading(true);
    _errorMessage = null;
    try {
      _todayAttendance = await _service.getTodayAttendance();
    } catch (error) {
      _errorMessage = error.toString().replaceFirst('Exception: ', '');
    } finally {
      _setLoading(false);
    }
  }

  Future<String> handleAttendanceAction() async {
    _setLoading(true);
    try {
      if (_todayAttendance?.checkInTime == null) {
        _todayAttendance = await _service.checkIn();
        return 'Checked in successfully';
      }
      if (_todayAttendance?.checkOutTime == null) {
        _todayAttendance = await _service.checkOut();
        return 'Checked out successfully';
      }
      throw Exception('Attendance is already complete for today');
    } catch (error) {
      _errorMessage = error.toString().replaceFirst('Exception: ', '');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  void reset() {
    _isLoading = false;
    _errorMessage = null;
    _todayAttendance = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
