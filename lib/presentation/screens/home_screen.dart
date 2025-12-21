import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:film_list/core/di/service_locator.dart';
import 'package:film_list/presentation/blocs/home/home_bloc.dart';
import 'package:film_list/presentation/widgets/movie_section.dart';
import 'package:film_list/presentation/widgets/debounce_search_bar.dart';
import 'package:film_list/presentation/widgets/movie_list_card.dart';

/// Home screen displaying movie sections
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<HomeBloc>()..add(const LoadHomeSections()),
      child: const HomeScreenContent(),
    );
  }
}

class HomeScreenContent extends StatefulWidget {
  const HomeScreenContent({super.key});

  @override
  State<HomeScreenContent> createState() => _HomeScreenContentState();
}

class _HomeScreenContentState extends State<HomeScreenContent> {
  bool _isSearchExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      appBar: _buildAppBar(context),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state.status == HomeStatus.loading && 
              state.nowPlaying.isEmpty) {
            return _buildLoadingState();
          } else if (state.status == HomeStatus.error && 
                     state.nowPlaying.isEmpty) {
            return _buildErrorState(context, state.errorMessage ?? 'Unknown error');
          } else if (state.isSearching) {
            return _buildSearchResults(context, state);
          }
          return _buildSections(context, state);
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    final bloc = context.read<HomeBloc>();
    return AppBar(
      backgroundColor: const Color(0xFF1A1A2E),
      elevation: 0,
      title: _isSearchExpanded
          ? null
          : const Row(
              children: [
                Icon(Icons.movie_filter_rounded, color: Colors.amber),
                SizedBox(width: 12),
                Text(
                  'Film List',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
      actions: [
        DebounceSearchBar(
          isExpanded: _isSearchExpanded,
          onExpandChanged: (expanded) {
            setState(() {
              _isSearchExpanded = expanded;
            });
          },
          onSearch: (query) {
            bloc.add(SearchMoviesHome(query: query));
          },
          onClear: () {
            bloc.add(const ClearSearchHome());
          },
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: CircularProgressIndicator(color: Colors.amber),
    );
  }

  Widget _buildSections(BuildContext context, HomeState state) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<HomeBloc>().add(const RefreshHomeSections());
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            // Now Playing Section
            MovieSection(
              title: '🎬 Now Playing',
              movies: state.nowPlaying,
              onMovieTap: (movie) => context.push('/movie/${movie.id}'),
            ),
            const SizedBox(height: 16),
            // Popular Section
            MovieSection(
              title: '🔥 Popular',
              movies: state.popular,
              onMovieTap: (movie) => context.push('/movie/${movie.id}'),
            ),
            const SizedBox(height: 16),
            // Top Rated Section
            MovieSection(
              title: '⭐ Top Rated',
              movies: state.topRated,
              onMovieTap: (movie) => context.push('/movie/${movie.id}'),
            ),
            const SizedBox(height: 16),
            // Upcoming Section
            MovieSection(
              title: '🎯 Upcoming',
              movies: state.upcoming,
              onMovieTap: (movie) => context.push('/movie/${movie.id}'),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchResults(BuildContext context, HomeState state) {
    final movies = state.searchResults;
    
    if (state.status == HomeStatus.loading) {
      return _buildLoadingState();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Search results header
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Search Results (${movies.length})',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              TextButton.icon(
                onPressed: () {
                  context.read<HomeBloc>().add(const ClearSearchHome());
                  setState(() => _isSearchExpanded = false);
                },
                icon: const Icon(Icons.clear, size: 16),
                label: const Text('Clear'),
                style: TextButton.styleFrom(foregroundColor: Colors.amber),
              ),
            ],
          ),
        ),
        // Search results grid
        Expanded(
          child: movies.isEmpty
              ? _buildEmptySearchState()
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 0.65,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: movies.length,
                    itemBuilder: (context, index) {
                      final movie = movies[index];
                      return MovieListCard(
                        movie: movie,
                        onTap: () => context.push('/movie/${movie.id}'),
                      );
                    },
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildEmptySearchState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 64,
            color: Colors.white38,
          ),
          SizedBox(height: 16),
          Text(
            'No movies found',
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              'Oops! Something went wrong',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(color: Colors.white),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: Colors.white70),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                context.read<HomeBloc>().add(const LoadHomeSections());
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}