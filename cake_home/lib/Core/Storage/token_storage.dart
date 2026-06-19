//abstract Class(),
import 'package:cake_home/Core/Storage/secure_token_storage.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageImplement extends TokenStorage {
  final storage = const FlutterSecureStorage(); //instance of secure storage
  @override
  Future<void> saveToken(String access, String refresh) async {
    //storing access and refresh token
    await storage.write(key: 'access', value: access);
    await storage.write(key: 'fresh', value: refresh);
    // getting Token(),
  }

  //getting access token
  //It is used in interceptor to provide automatic header modification
  @override
  Future<String?> getAccessToken() async {
    return await storage.read(key: 'access');
  }

  // getting refresh token
  //It will be used for login and logout
  @override
  Future<String?> getRefreshToken() async {
    return await storage.read(key: 'fresh');
  }

  //deleting data from the storage
  @override
  Future<void> clear() async {
    await storage.deleteAll();
  }
}
