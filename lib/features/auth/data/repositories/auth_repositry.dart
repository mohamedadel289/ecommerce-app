import 'package:ecommerce/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:ecommerce/features/auth/data/data_sources/local/auth_shared_pref_local_data_source.dart';
import 'package:ecommerce/features/auth/data/data_sources/remote/auth_api_remote_data_sources.dart';
import 'package:ecommerce/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:ecommerce/features/auth/data/models/login_request.dart';
import 'package:ecommerce/features/auth/data/models/register_request.dart';
import 'package:ecommerce/features/auth/data/models/user_model.dart';

class AuthRepositry {
  final AuthRemoteDataSource remoteDataSource = AuthAPIRemoteDataSources();
  final AuthLocalDataSource localDataSource = AuthSharedPrefLocalDataSource();
  Future<UserModel> register(RegisterRequest request) async {
    final response = await remoteDataSource.register(request);
    await localDataSource.saveToken(response.token);
    return response.user;
  }

  Future<UserModel> login(LoginRequest request) async {
    final response = await remoteDataSource.login(request);
    await localDataSource.saveToken(response.token);
    return response.user;
  }
}
