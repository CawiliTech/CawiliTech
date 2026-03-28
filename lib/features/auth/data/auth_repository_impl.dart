import '../../../core/network/api_client.dart';
import '../../../core/security/token_manager.dart';
import '../domain/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._apiClient, this._tokenManager);

  final ApiClient _apiClient;
  final TokenManager _tokenManager;

  @override
  Future<void> login({required String email, required String pin}) async {
    final response = await _apiClient.post('/auth/login', data: {'email': email, 'pin': pin});
    await _tokenManager.saveTokens(
      accessToken: response.data['access_token'] as String? ?? 'demo_access',
      refreshToken: response.data['refresh_token'] as String? ?? 'demo_refresh',
    );
  }

  @override
  Future<void> register({required String name, required String email, required String pin}) async {
    await _apiClient.post('/auth/register', data: {'name': name, 'email': email, 'pin': pin});
  }
}
