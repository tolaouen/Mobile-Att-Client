import '../core/constants/mock_config.dart';
import '../mock/mock_leave_requests.dart';
import '../mock/mock_leave_types.dart';
import '../models/leave_request_model.dart';
import '../models/leave_type_model.dart';

class MockLeaveService {
  final List<LeaveRequestModel> _requests = [...mockLeaveRequests];

  Future<List<LeaveRequestModel>> getLeaveRequests({
    required int month,
    required int year,
  }) async {
    await Future.delayed(MockConfig.simulatedDelay);
    return _requests
        .where(
          (item) =>
              item.startDate.month == month && item.startDate.year == year,
        )
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<List<LeaveTypeModel>> getLeaveTypes() async {
    await Future.delayed(MockConfig.simulatedDelay);
    return mockLeaveTypes;
  }

  Future<LeaveRequestModel> createLeaveRequest(
    LeaveRequestModel request,
  ) async {
    await Future.delayed(MockConfig.simulatedDelay);
    final created = request.copyWith(
      id: _requests.isEmpty ? 1 : _requests.last.id + 1,
    );
    _requests.add(created);
    return created;
  }

  Future<LeaveRequestModel?> getLeaveRequestById(int id) async {
    await Future.delayed(MockConfig.simulatedDelay);
    try {
      return _requests.firstWhere((item) => item.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> cancelLeaveRequest(int id) async {
    await Future.delayed(MockConfig.simulatedDelay);
    final index = _requests.indexWhere((item) => item.id == id);
    if (index >= 0) {
      _requests[index] = _requests[index].copyWith(
        status: _requests[index].status,
      );
    }
  }
}
