import '../../../shared/models/device_model.dart';

abstract class DevicesRepository {
  Future<List<DeviceModel>> fetchDevices();
  Future<DeviceModel> getDeviceById(String id);
  Future<void> reportStolen({required String deviceId, required String pin});
}
