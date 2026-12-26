import 'package:ecommerce/core/constants/constants.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@LazySingleton(as: AuthLocalDataSource)
class AuthSharedPrefLocalDataSource implements AuthLocalDataSource {
  final SharedPreferences _prefs;

  const AuthSharedPrefLocalDataSource(this._prefs);

  @override
  Future<void> saveToken(String token) async {
    try {
      await _prefs.setString(CacheKeys.token, token);
    } catch (e) {
      throw LocalException('Failed to save token: $e');
    }
  }

  @override
  Future<String> getToken() async {
    try {
      final token = _prefs.getString(CacheKeys.token);
      if (token == null) {
        throw const LocalException('Token not found in local storage.');
      }
      return token;
    } catch (e) {
      throw LocalException('Failed to retrieve token: $e');
    }
  }
}
