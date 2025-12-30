// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:admin/core/di/service_locator.dart' as _i616;
import 'package:admin/core/storage/local_db.dart' as _i392;
import 'package:admin/core/theme/theme_bloc.dart' as _i998;
import 'package:admin/features/main_page/presentation/state/page_index_cubit.dart'
    as _i960;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i392.HiveBoxes>(() => _i392.HiveBoxes());
    gh.lazySingleton<_i998.ThemeBloc>(() => _i998.ThemeBloc());
    gh.lazySingleton<_i960.PageIndexCubit>(() => _i960.PageIndexCubit());
    gh.lazySingleton<_i361.Dio>(
      () => registerModule.dio(gh<_i392.HiveBoxes>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i616.RegisterModule {}
