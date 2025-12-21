part of 'home_bloc.dart';

/// Status of home screen loading
enum HomeStatus { initial, loading, loaded, error }

/// State for home screen with multiple movie sections
class HomeState extends Equatable {
  final HomeStatus status;
  final List<Movie> nowPlaying;
  final List<Movie> popular;
  final List<Movie> topRated;
  final List<Movie> upcoming;
  final List<Movie> searchResults;
  final bool isSearching;
  final String? errorMessage;

  const HomeState({
    this.status = HomeStatus.initial,
    this.nowPlaying = const [],
    this.popular = const [],
    this.topRated = const [],
    this.upcoming = const [],
    this.searchResults = const [],
    this.isSearching = false,
    this.errorMessage,
  });

  HomeState copyWith({
    HomeStatus? status,
    List<Movie>? nowPlaying,
    List<Movie>? popular,
    List<Movie>? topRated,
    List<Movie>? upcoming,
    List<Movie>? searchResults,
    bool? isSearching,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      nowPlaying: nowPlaying ?? this.nowPlaying,
      popular: popular ?? this.popular,
      topRated: topRated ?? this.topRated,
      upcoming: upcoming ?? this.upcoming,
      searchResults: searchResults ?? this.searchResults,
      isSearching: isSearching ?? this.isSearching,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        nowPlaying,
        popular,
        topRated,
        upcoming,
        searchResults,
        isSearching,
        errorMessage,
      ];
}
