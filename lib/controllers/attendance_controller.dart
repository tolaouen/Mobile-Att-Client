import 'package:flutter/material.dart';

import '../models/attendance_model.dart';
import '../services/mock_attendance_service.dart';

class AttendanceController extends ChangeNotifier {
  AttendanceController(this._service);

  final MockAttendanceService _service;
  bool _isLoading = false;
  String? _errorMessage;
  List<AttendanceModel> _records = [];
  int _selectedMonth = DateTime.now().month;
  int _selectedYear = DateTime.now().year;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<AttendanceModel> get records => List.unmodifiable(_records);
  int get selectedMonth => _selectedMonth;
  int get selectedYear => _selectedYear;

  Future<void> loadAttendance() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      _records = await _service.getAttendanceRecords(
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

  void setMonth(int month) {
    _selectedMonth = month;
    loadAttendance();
  }

  void setYear(int year) {
    _selectedYear = year;
    loadAttendance();
  }

  void reset() {
    _records = [];
    _selectedMonth = DateTime.now().month;
    _selectedYear = DateTime.now().year;
    _errorMessage = null;
    notifyListeners();
  }
}
