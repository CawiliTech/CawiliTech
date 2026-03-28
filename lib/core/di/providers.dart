import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../features/auth/data/auth_repository_impl.dart';
import '../../features/auth/domain/auth_repository.dart';
import '../../features/device_trust/data/device_trust_repository_impl.dart';
import '../../features/device_trust/domain/device_trust_repository.dart';
import '../../features/devices/data/devices_repository_impl.dart';
import '../../features/devices/domain/devices_repository.dart';
import '../../features/notifications/data/notifications_repository_impl.dart';
import '../../features/notifications/domain/notifications_repository.dart';
import '../connectivity/connectivity_service.dart';
import '../network/api_client.dart';
import '../security/token_manager.dart';
import '../storage/secure_storage_service.dart';

final secureStorageProvider = Provider<SecureStorageService>(
  (ref) => SecureStorageService(const FlutterSecureStorage()),
);

final tokenManagerProvider = Provider<TokenManager>(
  (ref) => TokenManager(ref.watch(secureStorageProvider)),
);

final apiClientProvider = Provider<ApiClient>(
  (ref) => ApiClient(ref.watch(tokenManagerProvider)),
);

final connectivityServiceProvider = Provider<ConnectivityService>(
  (ref) => ConnectivityService(Connectivity()),
);

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepositoryImpl(ref.watch(apiClientProvider), ref.watch(tokenManagerProvider)),
);

final devicesRepositoryProvider = Provider<DevicesRepository>(
  (ref) => DevicesRepositoryImpl(ref.watch(apiClientProvider)),
);

final deviceTrustRepositoryProvider = Provider<DeviceTrustRepository>(
  (ref) => DeviceTrustRepositoryImpl(ref.watch(apiClientProvider), ref.watch(secureStorageProvider)),
);

final notificationsRepositoryProvider = Provider<NotificationsRepository>(
  (ref) => NotificationsRepositoryImpl(ref.watch(apiClientProvider)),
);
