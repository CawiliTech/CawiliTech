import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../domain/device_trust_state.dart';

final deviceTrustControllerProvider = AsyncNotifierProvider<DeviceTrustController, DeviceTrustState?>(
  DeviceTrustController.new,
);

class DeviceTrustController extends AsyncNotifier<DeviceTrustState?> {
  @override
  Future<DeviceTrustState?> build() async => null;

  Future<void> enrollCurrentDevice() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(deviceTrustRepositoryProvider).enrollDevice());
  }
}
