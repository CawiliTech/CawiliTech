import '../storage/secure_storage_service.dart';
import 'security_keys.dart';

class TokenManager {
  TokenManager(this._secureStorageService);

  final SecureStorageService _secureStorageService;

  Future<void> saveTokens({required String accessToken, required String refreshToken}) async {
    await _secureStorageService.write(SecurityKeys.accessToken, accessToken);
    await _secureStorageService.write(SecurityKeys.refreshToken, refreshToken);
  }

  Future<String?> getAccessToken() => _secureStorageService.read(SecurityKeys.accessToken);
  Future<String?> getRefreshToken() => _secureStorageService.read(SecurityKeys.refreshToken);

  Future<void> clearTokens() async {
    await _secureStorageService.delete(SecurityKeys.accessToken);
    await _secureStorageService.delete(SecurityKeys.refreshToken);
  }
}
