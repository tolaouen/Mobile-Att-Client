import '../core/constants/mock_config.dart';
import '../mock/mock_users.dart';
import '../models/user_model.dart';
import 'local_storage_service.dart';

class MockProfileService {
  final LocalStorageService _storage = LocalStorageService();
  UserModel _user = mockUser;

  Future<UserModel> getProfile() async {
    await Future.delayed(MockConfig.simulatedDelay);
    return _user;
  }

  Future<UserModel> updateProfile(UserModel user) async {
    await Future.delayed(MockConfig.simulatedDelay);
    _user = user;
    return _user;
  }

  Future<UserModel> updateProfilePhoto(String photo) async {
    await Future.delayed(MockConfig.simulatedDelay);
    _user = _user.copyWith(profilePhoto: photo);
    return _user;
  }

  Future<String> linkTelegram() async {
    await Future.delayed(MockConfig.simulatedDelay);
    await _storage.setTelegramLinked(true);
    return 'Telegram linked successfully';
  }

  Future<bool> isTelegramLinked() => _storage.getTelegramLinked();
}
