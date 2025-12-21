import 'package:film_list/data/models/movie_model.dart';
import 'package:film_list/data/models/watch_provider_model.dart';
import 'package:film_list/data/services/movie_api_service.dart';

/// Repository for movie data operations
class MovieRepository {
  final MovieApiService _apiService;

  MovieRepository({required MovieApiService apiService})
    : _apiService = apiService;

  /// Get popular movies
  Future<List<Movie>> getPopularMovies({int page = 1}) {
    return _apiService.getPopularMovies(page: page);
  }

  /// Get now playing movies
  Future<List<Movie>> getNowPlayingMovies({int page = 1}) {
    return _apiService.getNowPlayingMovies(page: page);
  }

  /// Get top rated movies
  Future<List<Movie>> getTopRatedMovies({int page = 1}) {
    return _apiService.getTopRatedMovies(page: page);
  }

  /// Get upcoming movies
  Future<List<Movie>> getUpcomingMovies({int page = 1}) {
    return _apiService.getUpcomingMovies(page: page);
  }

  /// Get movie details
  Future<Movie> getMovieDetails(int movieId) {
    return _apiService.getMovieDetails(movieId);
  }

  /// Get movie recommendations
  Future<List<Movie>> getMovieRecommendations(int movieId, {int page = 1}) {
    return _apiService.getMovieRecommendations(movieId, page: page);
  }

  /// Get similar movies
  Future<List<Movie>> getSimilarMovies(int movieId, {int page = 1}) {
    return _apiService.getSimilarMovies(movieId, page: page);
  }

  /// Get watch providers for a movie
  Future<WatchProviders?> getWatchProviders(
    int movieId, {
    String countryCode = 'IN',
  }) {
    return _apiService.getWatchProviders(movieId, countryCode: countryCode);
  }

  /// Search movies
  Future<List<Movie>> searchMovies(String query, {int page = 1}) {
    return _apiService.searchMovies(query, page: page);
  }
}
