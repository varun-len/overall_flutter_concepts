// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:interns_overall_test/framework/dependency_injection/modules/dio_api_client.dart'
    as _i910;
import 'package:interns_overall_test/framework/provider/dio/dio_client.dart'
    as _i491;
import 'package:interns_overall_test/framework/repository/Trip/contract/trip_contract.dart'
    as _i100;
import 'package:interns_overall_test/framework/repository/Trip/repository/trip_repository.dart'
    as _i200;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioApiClient = _$DioApiClient();
    gh.lazySingleton<_i491.DioClient>(
      () => dioApiClient.getDevelopmentDioClient(),
    );
    gh.lazySingleton<_i100.TripContract>(
        () => _i200.TripRepository(gh<_i491.DioClient>()));
    return this;
  }
}

class _$DioApiClient extends _i910.DioApiClient {}
