class LocalStorageService {
  static bool _loggedIn = false;
  static String _password = '12345678';
  static bool _locationEnabled = true;
  static bool _telegramLinked = false;

  Future<void> setLoggedIn(bool value) async {
    _loggedIn = value;
  }

  Future<bool> isLoggedIn() async => _loggedIn;

  Future<String> getPassword() async => _password;

  Future<void> setPassword(String value) async {
    _password = value;
  }

  Future<bool> getLocationEnabled() async => _locationEnabled;

  Future<void> setLocationEnabled(bool value) async {
    _locationEnabled = value;
  }

  Future<bool> getTelegramLinked() async => _telegramLinked;

  Future<void> setTelegramLinked(bool value) async {
    _telegramLinked = value;
  }
}
