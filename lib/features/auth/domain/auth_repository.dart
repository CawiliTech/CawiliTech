abstract class AuthRepository {
  Future<void> login({required String email, required String pin});
  Future<void> register({required String name, required String email, required String pin});
}
