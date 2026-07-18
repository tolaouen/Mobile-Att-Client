import 'package:flutter/material.dart';

import '../models/office_location_model.dart';
import '../services/mock_location_service.dart';

class LocationController extends ChangeNotifier {
  LocationController(this._service);

  final MockLocationService _service;
  bool _isLoading = false;
  bool _enabled = true;
  OfficeLocationModel? _office;

  bool get isLoading => _isLoading;
  bool get enabled => _enabled;
  OfficeLocationModel? get office => _office;

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();
    _enabled = await _service.getLocationEnabled();
    _office = await _service.getMockOfficeLocation();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> setEnabled(bool value) async {
    _isLoading = true;
    notifyListeners();
    await _service.setLocationEnabled(value);
    _enabled = value;
    _isLoading = false;
    notifyListeners();
  }

  void reset() {
    _enabled = true;
    _office = null;
    notifyListeners();
  }
}
