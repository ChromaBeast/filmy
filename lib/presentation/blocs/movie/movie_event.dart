part of 'movie_bloc.dart';

/// Base class for all movie events
sealed class MovieEvent extends Equatable {
  const MovieEvent();

  @override
  List<Object?> get props => [];
}

/// Event to fetch popular movies
class FetchPopularMovies extends MovieEvent {
  final int page;

  const FetchPopularMovies({this.page = 1});

  @override
  List<Object?> get props => [page];
}

/// Event to fetch movie details
class FetchMovieDetails extends MovieEvent {
  final int movieId;

  const FetchMovieDetails({required this.movieId});

  @override
  List<Object?> get props => [movieId];
}

/// Event to search movies
class SearchMovies extends MovieEvent {
  final String query;
  final int page;

  const SearchMovies({required this.query, this.page = 1});

  @override
  List<Object?> get props => [query, page];
}

/// Event to clear search and show popular movies
class ClearSearch extends MovieEvent {
  const ClearSearch();
}
