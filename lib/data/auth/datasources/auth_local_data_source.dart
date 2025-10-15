import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/error/exceptions.dart';

abstract class AuthLocalDataSource {
  Future<String?> getAuthToken();
  Future<void> saveAuthToken(String token);
  Future<void> removeAuthToken();
  Future<bool> isLoggedIn();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const String _authTokenKey = 'AUTH_TOKEN';

  AuthLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<String?> getAuthToken() async {
    try {
      return sharedPreferences.getString(_authTokenKey);
    } catch (e) {
      throw CacheException('Failed to get auth token');
    }
  }

  @override
  Future<void> saveAuthToken(String token) async {
    try {
      await sharedPreferences.setString(_authTokenKey, token);
    } catch (e) {
      throw CacheException('Failed to save auth token');
    }
  }

  @override
  Future<void> removeAuthToken() async {
    try {
      await sharedPreferences.remove(_authTokenKey);
    } catch (e) {
      throw CacheException('Failed to remove auth token');
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    try {
      final token = sharedPreferences.getString(_authTokenKey);
      return token != null;
    } catch (e) {
      throw CacheException('Failed to check login status');
    }
  }
}
