part of 'movie_bloc.dart';

/// Base class for all movie states
sealed class MovieState extends Equatable {
  const MovieState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class MovieInitial extends MovieState {
  const MovieInitial();
}

/// Loading state
class MovieLoading extends MovieState {
  const MovieLoading();
}

/// State when movies list is loaded
class MoviesLoaded extends MovieState {
  final List<Movie> movies;
  final bool isSearchResult;

  const MoviesLoaded({
    required this.movies,
    this.isSearchResult = false,
  });

  @override
  List<Object?> get props => [movies, isSearchResult];
}

/// State when movie details are loaded
class MovieDetailLoaded extends MovieState {
  final Movie movie;

  const MovieDetailLoaded({required this.movie});

  @override
  List<Object?> get props => [movie];
}

/// Error state
class MovieError extends MovieState {
  final String message;

  const MovieError({required this.message});

  @override
  List<Object?> get props => [message];
}
