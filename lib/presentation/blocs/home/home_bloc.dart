import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:film_list/data/models/movie_model.dart';
import 'package:film_list/data/repositories/movie_repository.dart';

part 'home_event.dart';
part 'home_state.dart';

/// Bloc for managing home screen state with multiple movie sections
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final MovieRepository _repository;

  HomeBloc({required MovieRepository repository})
      : _repository = repository,
        super(const HomeState()) {
    on<LoadHomeSections>(_onLoadHomeSections);
    on<RefreshHomeSections>(_onRefreshHomeSections);
    on<SearchMoviesHome>(_onSearchMovies);
    on<ClearSearchHome>(_onClearSearch);
  }

  Future<void> _onLoadHomeSections(
    LoadHomeSections event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStatus.loading));
    
    try {
      // Fetch all sections concurrently
      final results = await Future.wait([
        _repository.getNowPlayingMovies(),
        _repository.getPopularMovies(),
        _repository.getTopRatedMovies(),
        _repository.getUpcomingMovies(),
      ]);

      emit(state.copyWith(
        status: HomeStatus.loaded,
        nowPlaying: results[0],
        popular: results[1],
        topRated: results[2],
        upcoming: results[3],
      ));
    } catch (e) {
      emit(state.copyWith(
        status: HomeStatus.error,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onRefreshHomeSections(
    RefreshHomeSections event,
    Emitter<HomeState> emit,
  ) async {
    try {
      final results = await Future.wait([
        _repository.getNowPlayingMovies(),
        _repository.getPopularMovies(),
        _repository.getTopRatedMovies(),
        _repository.getUpcomingMovies(),
      ]);

      emit(state.copyWith(
        status: HomeStatus.loaded,
        nowPlaying: results[0],
        popular: results[1],
        topRated: results[2],
        upcoming: results[3],
        isSearching: false,
        searchResults: const [],
      ));
    } catch (e) {
      emit(state.copyWith(
        status: HomeStatus.error,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onSearchMovies(
    SearchMoviesHome event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(
      status: HomeStatus.loading,
      isSearching: true,
    ));

    try {
      final movies = await _repository.searchMovies(event.query);
      emit(state.copyWith(
        status: HomeStatus.loaded,
        searchResults: movies,
        isSearching: true,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: HomeStatus.error,
        errorMessage: e.toString(),
      ));
    }
  }

  void _onClearSearch(
    ClearSearchHome event,
    Emitter<HomeState> emit,
  ) {
    emit(state.copyWith(
      isSearching: false,
      searchResults: const [],
    ));
  }
}
