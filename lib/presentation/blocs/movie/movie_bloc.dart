import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:film_list/data/models/movie_model.dart';
import 'package:film_list/data/repositories/movie_repository.dart';

part 'movie_event.dart';
part 'movie_state.dart';

/// Bloc for managing movie-related state
class MovieBloc extends Bloc<MovieEvent, MovieState> {
  final MovieRepository _repository;

  MovieBloc({required MovieRepository repository})
      : _repository = repository,
        super(const MovieInitial()) {
    on<FetchPopularMovies>(_onFetchPopularMovies);
    on<FetchMovieDetails>(_onFetchMovieDetails);
    on<SearchMovies>(_onSearchMovies);
    on<ClearSearch>(_onClearSearch);
  }

  Future<void> _onFetchPopularMovies(
    FetchPopularMovies event,
    Emitter<MovieState> emit,
  ) async {
    emit(const MovieLoading());
    try {
      final movies = await _repository.getPopularMovies(page: event.page);
      emit(MoviesLoaded(movies: movies));
    } catch (e) {
      emit(MovieError(message: e.toString()));
    }
  }

  Future<void> _onFetchMovieDetails(
    FetchMovieDetails event,
    Emitter<MovieState> emit,
  ) async {
    emit(const MovieLoading());
    try {
      final movie = await _repository.getMovieDetails(event.movieId);
      emit(MovieDetailLoaded(movie: movie));
    } catch (e) {
      emit(MovieError(message: e.toString()));
    }
  }

  Future<void> _onSearchMovies(
    SearchMovies event,
    Emitter<MovieState> emit,
  ) async {
    emit(const MovieLoading());
    try {
      final movies = await _repository.searchMovies(
        event.query,
        page: event.page,
      );
      emit(MoviesLoaded(movies: movies, isSearchResult: true));
    } catch (e) {
      emit(MovieError(message: e.toString()));
    }
  }

  Future<void> _onClearSearch(
    ClearSearch event,
    Emitter<MovieState> emit,
  ) async {
    add(const FetchPopularMovies());
  }
}
