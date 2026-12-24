import 'package:ecommerce/core/constants/constants.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthSharedPrefLocalDataSource implements AuthLocalDataSource {
  @override
  Future<void> saveToken(String token) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      prefs.setString(CacheKeys.token, token);
    } catch (e) {
      throw LocalException('Failed to save token: $e');
    }
  }

  @override
  Future<String> getToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString(CacheKeys.token);
      if (token == null) {
        throw const LocalException('Token not found in local storage.');
      }
      return token;
    } catch (e) {
      throw LocalException('Failed to retrieve token: $e');
    }
  }
}
