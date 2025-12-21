part of 'home_bloc.dart';

/// Base class for all home events
sealed class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

/// Event to load all home sections
class LoadHomeSections extends HomeEvent {
  const LoadHomeSections();
}

/// Event to refresh all home sections
class RefreshHomeSections extends HomeEvent {
  const RefreshHomeSections();
}

/// Event to search movies from home
class SearchMoviesHome extends HomeEvent {
  final String query;

  const SearchMoviesHome({required this.query});

  @override
  List<Object?> get props => [query];
}

/// Event to clear search and show sections
class ClearSearchHome extends HomeEvent {
  const ClearSearchHome();
}
