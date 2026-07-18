import 'package:flutter/material.dart';

class SettingsController extends ChangeNotifier {
  String _telegramCode = '';

  String get telegramCode => _telegramCode;

  void generateTelegramCode() {
    final millis = DateTime.now().millisecondsSinceEpoch.toString();
    _telegramCode = millis.substring(millis.length - 6);
    notifyListeners();
  }

  void reset() {
    _telegramCode = '';
    notifyListeners();
  }
}
