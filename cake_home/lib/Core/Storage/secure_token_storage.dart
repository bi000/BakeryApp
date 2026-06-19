// abstract class Implementation(),
abstract class TokenStorage {
  //saving token in secure storage
  Future<void> saveToken(String access, String refresh);
  //getting access token
  Future<String?> getAccessToken();
  //getting freshToken
  Future<String?> getRefreshToken();
  //clearing storage
  Future<void> clear();
}
