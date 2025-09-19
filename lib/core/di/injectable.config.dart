// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:voca_voca/core/network/dio/dio_api_client.dart' as _i1056;
import 'package:voca_voca/core/repository/auth/auth_repository.dart' as _i269;
import 'package:voca_voca/core/repository/practice/practice_repo.dart' as _i466;
import 'package:voca_voca/core/repository/profile/profile_repository.dart'
    as _i549;
import 'package:voca_voca/core/repository/translation/translation_repository.dart'
    as _i490;
import 'package:voca_voca/pages/home/cubit/home_cubit.dart' as _i982;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt $initGetIt({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i490.TranslationRepository>(
      () => _i490.TranslationRepository(),
    );
    gh.lazySingleton<_i269.AuthRepository>(() => _i269.AuthRepository());
    gh.lazySingleton<_i549.ProfileRepository>(() => _i549.ProfileRepository());
    gh.lazySingleton<_i466.PracticeRepo>(() => _i466.PracticeRepo());
    gh.lazySingleton<_i1056.DioUtil>(() => _i1056.DioUtil());
    gh.lazySingleton<_i982.HomeCubit>(
      () => _i982.HomeCubit(repository: gh<_i490.TranslationRepository>()),
    );
    return this;
  }
}
