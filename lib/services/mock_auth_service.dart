import '../core/constants/app_strings.dart';
import '../core/constants/mock_config.dart';
import '../mock/mock_users.dart';
import '../models/user_model.dart';
import 'local_storage_service.dart';
import 'mock_profile_service.dart';

class MockAuthService {
  MockAuthService({required MockProfileService profileService})
    : _profileService = profileService;

  final LocalStorageService _storage = LocalStorageService();
  final MockProfileService _profileService;

  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(MockConfig.simulatedDelay);
    final savedPassword = await _storage.getPassword();
    if (email.trim() == AppStrings.loginEmail &&
        password.trim() == savedPassword) {
      await _storage.setLoggedIn(true);
      return mockUser;
    }
    throw Exception('Incorrect email or password');
  }

  Future<void> logout() async {
    await Future.delayed(MockConfig.simulatedDelay);
    await _storage.setLoggedIn(false);
  }

  Future<UserModel?> getCurrentUser() async {
    await Future.delayed(MockConfig.simulatedDelay);
    final loggedIn = await _storage.isLoggedIn();
    if (!loggedIn) {
      return null;
    }
    return _profileService.getProfile();
  }

  Future<bool> isLoggedIn() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return _storage.isLoggedIn();
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await Future.delayed(MockConfig.simulatedDelay);
    final savedPassword = await _storage.getPassword();
    if (currentPassword != savedPassword) {
      throw Exception('Current password is incorrect');
    }
    await _storage.setPassword(newPassword);
  }
}
