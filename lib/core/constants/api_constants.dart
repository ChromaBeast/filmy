/// API Constants for TMDB
class ApiConstants {
  ApiConstants._();

  /// TMDB API Key - Replace with your own key from https://www.themoviedb.org/
  static const String apiKey = '63dfb687fa4b97cf550a9b1687fd1830';

  /// Base URL for TMDB API
  static const String baseUrl = 'https://api.themoviedb.org/3';

  /// Base URL for TMDB images
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p';

  /// Get popular movies endpoint
  static String popularMovies(int page) =>
      '$baseUrl/movie/popular?api_key=$apiKey&page=$page';

  /// Get now playing movies endpoint
  static String nowPlayingMovies(int page) =>
      '$baseUrl/movie/now_playing?api_key=$apiKey&page=$page';

  /// Get top rated movies endpoint
  static String topRatedMovies(int page) =>
      '$baseUrl/movie/top_rated?api_key=$apiKey&page=$page';

  /// Get upcoming movies endpoint
  static String upcomingMovies(int page) =>
      '$baseUrl/movie/upcoming?api_key=$apiKey&page=$page';

  /// Get movie details endpoint
  static String movieDetails(int movieId) =>
      '$baseUrl/movie/$movieId?api_key=$apiKey';

  /// Get movie recommendations endpoint
  static String movieRecommendations(int movieId, {int page = 1}) =>
      '$baseUrl/movie/$movieId/recommendations?api_key=$apiKey&page=$page';

  /// Get similar movies endpoint
  static String similarMovies(int movieId, {int page = 1}) =>
      '$baseUrl/movie/$movieId/similar?api_key=$apiKey&page=$page';

  /// Search movies endpoint
  static String searchMovies(String query, int page) =>
      '$baseUrl/search/movie?api_key=$apiKey&query=$query&page=$page';

  /// Get watch providers endpoint (streaming, rent, buy)
  static String watchProviders(int movieId) =>
      '$baseUrl/movie/$movieId/watch/providers?api_key=$apiKey';

  /// Get full poster path
  static String posterPath(String path) => '$imageBaseUrl/w500$path';

  /// Get full backdrop path
  static String backdropPath(String path) => '$imageBaseUrl/original$path';
}
