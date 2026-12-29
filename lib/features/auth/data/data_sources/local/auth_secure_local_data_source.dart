import 'package:ecommerce/core/constants/constants.dart';
import 'package:ecommerce/core/errors/exceptions.dart';
import 'package:ecommerce/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthLocalDataSource)
class AuthSecureLocalDataSource implements AuthLocalDataSource {
  final FlutterSecureStorage _secureStorage;

  const AuthSecureLocalDataSource(this._secureStorage);

  @override
  Future<void> saveToken(String token) async {
    try {
      await _secureStorage.write(key: CacheKeys.token, value: token);
    } catch (e) {
      throw LocalException('Failed to save token: $e');
    }
  }

  @override
  Future<String> getToken() async {
    final String? token;
    try {
      token = await _secureStorage.read(key: CacheKeys.token);
    } catch (e) {
      throw LocalException('Failed to retrieve token: $e');
    }
    if (token == null || token.isEmpty) {
      throw const LocalException('Token not found in local storage.');
    }
    return token;
  }

  @override
  Future<void> deleteToken() async {
    try {
      await _secureStorage.delete(key: CacheKeys.token);
    } catch (e) {
      throw LocalException('Failed to delete token: $e');
    }
  }
}
