import 'package:get_it/get_it.dart';
import 'package:film_list/data/repositories/movie_repository.dart';
import 'package:film_list/data/services/movie_api_service.dart';
import 'package:film_list/presentation/blocs/movie/movie_bloc.dart';
import 'package:film_list/presentation/blocs/home/home_bloc.dart';

/// Global service locator instance
final GetIt getIt = GetIt.instance;

/// Setup all dependencies using get_it
void setupServiceLocator() {
  // Services
  getIt.registerLazySingleton<MovieApiService>(
    () => MovieApiService(),
  );

  // Repositories
  getIt.registerLazySingleton<MovieRepository>(
    () => MovieRepository(apiService: getIt<MovieApiService>()),
  );

  // Blocs
  getIt.registerFactory<MovieBloc>(
    () => MovieBloc(repository: getIt<MovieRepository>()),
  );

  getIt.registerFactory<HomeBloc>(
    () => HomeBloc(repository: getIt<MovieRepository>()),
  );
}
