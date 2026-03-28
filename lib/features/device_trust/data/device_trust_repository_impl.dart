import 'dart:convert';

import 'package:battery_plus/battery_plus.dart';
import 'package:crypto/crypto.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:local_auth/local_auth.dart';
import 'package:uuid/uuid.dart';

import '../../../core/network/api_client.dart';
import '../../../core/security/security_keys.dart';
import '../../../core/storage/secure_storage_service.dart';
import '../domain/device_signals.dart';
import '../domain/device_trust_repository.dart';
import '../domain/device_trust_state.dart';
import 'device_signal_collector.dart';

class DeviceTrustRepositoryImpl implements DeviceTrustRepository {
  DeviceTrustRepositoryImpl(this._apiClient, this._secureStorageService)
      : _signalCollector = DeviceSignalCollector(DeviceInfoPlugin(), Battery(), LocalAuthentication());

  final ApiClient _apiClient;
  final SecureStorageService _secureStorageService;
  final DeviceSignalCollector _signalCollector;

  @override
  Future<String> getOrCreateInstallationId() async {
    final existing = await _secureStorageService.read(SecurityKeys.installationId);
    if (existing != null && existing.isNotEmpty) return existing;

    final id = const Uuid().v4();
    await _secureStorageService.write(SecurityKeys.installationId, id);
    return id;
  }

  @override
  Future<DeviceSignals> collectSignals() => _signalCollector.collect();

  @override
  Future<String> createDeviceFingerprint(DeviceSignals signals) async {
    final data = signals.values;
    final fingerprintPayload = [
      data['model'],
      data['os_version'] ?? data['system_version'],
      data['app_version'],
      data['screen_size'],
      data['screen_density'] ?? '',
      data['locale'],
      data['timezone'],
      data['install_source'] ?? 'unknown',
    ].join('|');

    return sha256.convert(utf8.encode(fingerprintPayload)).toString();
  }

  @override
  Future<DeviceTrustState> enrollDevice() async {
    final installationId = await getOrCreateInstallationId();
    final signals = await collectSignals();
    final fingerprint = await createDeviceFingerprint(signals);

    final response = await _apiClient.post('/device/enroll', data: {
      'device_signals': signals.toJson(),
      'device_fingerprint': fingerprint,
      'installation_id': installationId,
    });

    final state = DeviceTrustState.fromJson(response.data as Map<String, dynamic>);
    await _secureStorageService.write(SecurityKeys.trustState, jsonEncode(state.toJson()));
    return state;
  }
}
