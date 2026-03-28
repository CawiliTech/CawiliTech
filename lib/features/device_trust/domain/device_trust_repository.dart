import 'device_signals.dart';
import 'device_trust_state.dart';

abstract class DeviceTrustRepository {
  Future<String> getOrCreateInstallationId();
  Future<DeviceSignals> collectSignals();
  Future<String> createDeviceFingerprint(DeviceSignals signals);
  Future<DeviceTrustState> enrollDevice();
}
