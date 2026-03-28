import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';

final authControllerProvider = StateNotifierProvider<AuthController, AsyncValue<void>>(
  (ref) => AuthController(ref),
);

class AuthController extends StateNotifier<AsyncValue<void>> {
  AuthController(this._ref) : super(const AsyncData(null));

  final Ref _ref;

  Future<void> login(String email, String pin) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _ref.read(authRepositoryProvider).login(email: email, pin: pin));
  }
}
