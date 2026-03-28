import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../../shared/models/device_model.dart';

final devicesControllerProvider = AutoDisposeAsyncNotifierProvider<DevicesController, List<DeviceModel>>(
  DevicesController.new,
);

class DevicesController extends AutoDisposeAsyncNotifier<List<DeviceModel>> {
  @override
  Future<List<DeviceModel>> build() => ref.read(devicesRepositoryProvider).fetchDevices();

  Future<void> refreshDevices() async => state = await AsyncValue.guard(() => ref.read(devicesRepositoryProvider).fetchDevices());

  Future<void> reportStolen({required String deviceId, required String pin}) async {
    await ref.read(devicesRepositoryProvider).reportStolen(deviceId: deviceId, pin: pin);
    await refreshDevices();
  }
}
