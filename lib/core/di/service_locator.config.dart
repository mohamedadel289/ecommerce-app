// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:ecommerce/core/di/register_module.dart' as _i709;
import 'package:ecommerce/features/auth/data/data_sources/local/auth_local_data_source.dart'
    as _i395;
import 'package:ecommerce/features/auth/data/data_sources/local/auth_secure_local_data_source.dart'
    as _i365;
import 'package:ecommerce/features/auth/data/data_sources/remote/auth_api_remote_data_sources.dart'
    as _i967;
import 'package:ecommerce/features/auth/data/data_sources/remote/auth_remote_data_source.dart'
    as _i385;
import 'package:ecommerce/features/auth/data/repositories/auth_repositry_impl.dart'
    as _i864;
import 'package:ecommerce/features/auth/domain/repositories/auth_repositry.dart'
    as _i216;
import 'package:ecommerce/features/auth/domain/use_cases/login_use_case.dart'
    as _i503;
import 'package:ecommerce/features/auth/domain/use_cases/register_use_case.dart'
    as _i964;
import 'package:ecommerce/features/auth/presentation/cubit/auth_cubit.dart'
    as _i350;
import 'package:ecommerce/features/home/data/data_sources/remote/home_api_remote_data_source.dart'
    as _i24;
import 'package:ecommerce/features/home/data/data_sources/remote/home_remote_data_source.dart'
    as _i329;
import 'package:ecommerce/features/home/data/repositories/home_repository_impl.dart'
    as _i1028;
import 'package:ecommerce/features/home/domain/repositories/home_repository.dart'
    as _i572;
import 'package:ecommerce/features/home/domain/use_cases/get_categories_use_case.dart'
    as _i32;
import 'package:ecommerce/features/home/presentation/cubit/home_cubit.dart'
    as _i669;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => registerModule.secureStorage,
    );
    gh.lazySingleton<_i329.HomeRemoteDataSource>(
      () => _i24.HomeApiRemoteDataSource(dio: gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i385.AuthRemoteDataSource>(
      () => _i967.AuthAPIRemoteDataSources(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i395.AuthLocalDataSource>(
      () => _i365.AuthSecureLocalDataSource(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i572.Homerepository>(
      () => _i1028.HomeRepositoryImpl(
        remoteDataSource: gh<_i329.HomeRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i216.AuthRepositry>(
      () => _i864.AuthRepositryImpl(
        remoteDataSource: gh<_i385.AuthRemoteDataSource>(),
        localDataSource: gh<_i395.AuthLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i32.GetCategoriesUseCase>(
      () => _i32.GetCategoriesUseCase(repository: gh<_i572.Homerepository>()),
    );
    gh.lazySingleton<_i503.LoginUseCase>(
      () => _i503.LoginUseCase(authRepository: gh<_i216.AuthRepositry>()),
    );
    gh.lazySingleton<_i964.RegisterUseCase>(
      () => _i964.RegisterUseCase(authRepository: gh<_i216.AuthRepositry>()),
    );
    gh.factory<_i669.HomeCubit>(
      () => _i669.HomeCubit(gh<_i32.GetCategoriesUseCase>()),
    );
    gh.factory<_i350.AuthCubit>(
      () => _i350.AuthCubit(
        gh<_i503.LoginUseCase>(),
        gh<_i964.RegisterUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i709.RegisterModule {}
