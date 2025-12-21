import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:film_list/core/constants/api_constants.dart';
import 'package:film_list/core/network/logging_client.dart';
import 'package:film_list/data/models/movie_model.dart';
import 'package:film_list/data/models/watch_provider_model.dart';

/// Service for TMDB API calls
class MovieApiService {
  final http.Client _client;
  final int maxRetries;
  final Duration initialRetryDelay;

  MovieApiService({
    http.Client? client,
    this.maxRetries = 3,
    this.initialRetryDelay = const Duration(milliseconds: 500),
  }) : _client = client ?? LoggingClient();

  /// Fetch popular movies
  Future<List<Movie>> getPopularMovies({int page = 1}) async {
    return _fetchMovies(ApiConstants.popularMovies(page));
  }

  /// Fetch now playing movies
  Future<List<Movie>> getNowPlayingMovies({int page = 1}) async {
    return _fetchMovies(ApiConstants.nowPlayingMovies(page));
  }

  /// Fetch top rated movies
  Future<List<Movie>> getTopRatedMovies({int page = 1}) async {
    return _fetchMovies(ApiConstants.topRatedMovies(page));
  }

  /// Fetch upcoming movies
  Future<List<Movie>> getUpcomingMovies({int page = 1}) async {
    return _fetchMovies(ApiConstants.upcomingMovies(page));
  }

  /// Fetch movie recommendations
  Future<List<Movie>> getMovieRecommendations(int movieId, {int page = 1}) async {
    return _fetchMovies(ApiConstants.movieRecommendations(movieId, page: page));
  }

  /// Fetch similar movies
  Future<List<Movie>> getSimilarMovies(int movieId, {int page = 1}) async {
    return _fetchMovies(ApiConstants.similarMovies(movieId, page: page));
  }

  /// Fetch watch providers for a movie (streaming, rent, buy)
  /// [countryCode] - ISO 3166-1 country code (e.g., 'US', 'IN', 'GB')
  Future<WatchProviders?> getWatchProviders(int movieId, {String countryCode = 'US'}) async {
    return _executeWithRetry(() async {
      final response = await _client.get(
        Uri.parse(ApiConstants.watchProviders(movieId)),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final results = data['results'] as Map<String, dynamic>?;
        
        if (results == null || !results.containsKey(countryCode)) {
          return null;
        }
        
        return WatchProviders.fromJson(results[countryCode] as Map<String, dynamic>);
      } else {
        throw Exception('Failed to load watch providers: ${response.statusCode}');
      }
    });
  }

  /// Generic fetch movies helper with retry logic
  Future<List<Movie>> _fetchMovies(String url) async {
    return _executeWithRetry(() async {
      final response = await _client.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final results = data['results'] as List<dynamic>;
        return results.map((json) => Movie.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load movies: ${response.statusCode}');
      }
    });
  }

  /// Execute a function with retry logic and exponential backoff
  Future<T> _executeWithRetry<T>(Future<T> Function() fn) async {
    int attempt = 0;
    Duration delay = initialRetryDelay;

    while (true) {
      try {
        return await fn();
      } catch (e) {
        attempt++;
        if (attempt >= maxRetries) {
          rethrow;
        }
        
        // Check if it's a retryable error (connection issues)
        final isRetryable = e.toString().contains('Connection reset') ||
            e.toString().contains('SocketException') ||
            e.toString().contains('ClientException');
        
        if (!isRetryable) {
          rethrow;
        }

        // Wait with exponential backoff before retrying
        await Future.delayed(delay);
        delay *= 2; // Exponential backoff
      }
    }
  }

  /// Fetch movie details by ID
  Future<Movie> getMovieDetails(int movieId) async {
    return _executeWithRetry(() async {
      final response = await _client.get(
        Uri.parse(ApiConstants.movieDetails(movieId)),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Movie.fromJson(data);
      } else {
        throw Exception('Failed to load movie details: ${response.statusCode}');
      }
    });
  }

  /// Search movies by query
  Future<List<Movie>> searchMovies(String query, {int page = 1}) async {
    return _executeWithRetry(() async {
      final response = await _client.get(
        Uri.parse(ApiConstants.searchMovies(query, page)),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final results = data['results'] as List<dynamic>;
        return results.map((json) => Movie.fromJson(json)).toList();
      } else {
        throw Exception('Failed to search movies: ${response.statusCode}');
      }
    });
  }

  /// Dispose the client
  void dispose() {
    _client.close();
  }
}
