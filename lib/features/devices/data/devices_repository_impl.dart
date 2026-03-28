import '../../../core/network/api_client.dart';
import '../../../shared/models/device_model.dart';
import '../domain/devices_repository.dart';

class DevicesRepositoryImpl implements DevicesRepository {
  DevicesRepositoryImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<List<DeviceModel>> fetchDevices() async {
    final response = await _apiClient.get('/devices');
    final list = (response.data['data'] as List<dynamic>? ?? <dynamic>[])
        .map((item) => DeviceModel.fromJson(item as Map<String, dynamic>))
        .toList();
    return list;
  }

  @override
  Future<DeviceModel> getDeviceById(String id) async {
    final response = await _apiClient.get('/devices/$id');
    return DeviceModel.fromJson(response.data['data'] as Map<String, dynamic>);
  }

  @override
  Future<void> reportStolen({required String deviceId, required String pin}) async {
    await _apiClient.post('/devices/$deviceId/report-stolen', data: {'pin': pin});
  }
}
