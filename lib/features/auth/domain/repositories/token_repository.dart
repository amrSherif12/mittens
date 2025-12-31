abstract class TokenRepository {
  String? getToken();
  Future<void> saveToken(String token);
  Future<void> clearToken();
}
