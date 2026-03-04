import 'package:country/core/database/database_helper.dart';
import 'package:country/features/country_list/data/datasources/country_list_remote_datasource/country_list_remote_datasource.dart';
import 'package:country/features/country_list/data/datasources/country_list_remote_datasource/country_list_remote_datasource_impl.dart';
import 'package:country/features/country_list/data/repositories/country_repository_impl.dart';
import 'package:country/features/country_list/domain/repositories/country_repository.dart';
import 'package:country/features/country_list/domain/usecases/get_countries.dart';
import 'package:country/features/country_list/domain/usecases/get_country_details.dart';
import 'package:country/features/country_list/domain/usecases/search_countries.dart';
import 'package:country/features/country_list/presentation/bloc/country_list_bloc.dart';
import 'package:country/features/country_list/presentation/bloc/country_details_bloc.dart';
import 'package:country/core/theme/theme_preferences.dart';
import 'package:country/core/theme/theme_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

final sl = GetIt.instance;

Future<void> init() async {
  //! Features - Country List
  // Bloc
  sl.registerFactory(
    () => CountryListBloc(getCountries: sl(), searchCountriesUsecase: sl()),
  );
  sl.registerFactory(
    () => CountryDetailsBloc(getCountryDetails: sl(), dbHelper: sl()),
  );
  sl.registerLazySingleton(() => ThemeCubit(themePreferences: sl()));

  // Use cases
  sl.registerLazySingleton(() => GetCountries(sl()));
  sl.registerLazySingleton(() => SearchCountries(sl()));
  sl.registerLazySingleton(() => GetCountryDetails(sl()));

  // Repository
  sl.registerLazySingleton<CountryRepository>(
    () => CountryRepositoryImpl(remoteDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<CountryRemoteDataSource>(
    () => CountryRemoteDataSourceImpl(client: sl()),
  );

  //! Core
  sl.registerLazySingleton(() => DatabaseHelper());
  sl.registerLazySingleton(() => ThemePreferences());

  //! External
  sl.registerLazySingleton(() => http.Client());
}
