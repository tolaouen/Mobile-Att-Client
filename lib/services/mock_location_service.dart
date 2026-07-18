import '../core/constants/mock_config.dart';
import '../mock/mock_office_location.dart';
import '../models/office_location_model.dart';
import 'local_storage_service.dart';

class MockLocationService {
  final LocalStorageService _storage = LocalStorageService();

  Future<bool> getLocationEnabled() async {
    await Future.delayed(MockConfig.simulatedDelay);
    return _storage.getLocationEnabled();
  }

  Future<void> setLocationEnabled(bool value) async {
    await Future.delayed(MockConfig.simulatedDelay);
    await _storage.setLocationEnabled(value);
  }

  Future<OfficeLocationModel> getMockOfficeLocation() async {
    await Future.delayed(MockConfig.simulatedDelay);
    return mockOfficeLocation;
  }
}
