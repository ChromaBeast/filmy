import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:film_list/core/di/service_locator.dart';
import 'package:film_list/data/models/movie_model.dart';
import 'package:film_list/data/repositories/movie_repository.dart';
import 'package:film_list/presentation/widgets/movie_list_card.dart';

/// A widget that displays related movies (recommendations) for a movie.
class RelatedMoviesSection extends StatefulWidget {
  final int movieId;
  final String title;

  const RelatedMoviesSection({
    super.key,
    required this.movieId,
    this.title = 'You May Also Like',
  });

  @override
  State<RelatedMoviesSection> createState() => _RelatedMoviesSectionState();
}

class _RelatedMoviesSectionState extends State<RelatedMoviesSection> {
  List<Movie>? _movies;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadRecommendations();
  }

  Future<void> _loadRecommendations() async {
    try {
      final repository = getIt<MovieRepository>();
      final movies = await repository.getMovieRecommendations(widget.movieId);
      if (mounted) {
        setState(() {
          _movies = movies;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const SizedBox(
        height: 200,
        child: Center(
          child: CircularProgressIndicator(color: Colors.amber),
        ),
      );
    }

    if (_error != null || _movies == null || _movies!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text(
            widget.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _movies!.length,
            itemBuilder: (context, index) {
              final movie = _movies![index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: MovieListCard(
                  movie: movie,
                  onTap: () => context.push('/movie/${movie.id}'),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
