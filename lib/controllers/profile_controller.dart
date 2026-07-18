import 'package:flutter/material.dart';

import '../models/user_model.dart';
import '../services/mock_profile_service.dart';

class ProfileController extends ChangeNotifier {
  ProfileController(this._service);

  final MockProfileService _service;
  bool _isLoading = false;
  String? _errorMessage;
  UserModel? _user;
  bool _telegramLinked = false;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  UserModel? get user => _user;
  bool get telegramLinked => _telegramLinked;

  Future<void> loadProfile() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      _user = await _service.getProfile();
      _telegramLinked = await _service.isTelegramLinked();
    } catch (error) {
      _errorMessage = error.toString().replaceFirst('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> linkTelegram() async {
    _isLoading = true;
    notifyListeners();
    await _service.linkTelegram();
    _telegramLinked = true;
    _isLoading = false;
    notifyListeners();
  }

  void setUser(UserModel user) {
    _user = user;
    notifyListeners();
  }

  void reset() {
    _user = null;
    _telegramLinked = false;
    _errorMessage = null;
    notifyListeners();
  }
}
