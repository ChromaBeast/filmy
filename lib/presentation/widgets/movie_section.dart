import 'package:flutter/material.dart';
import 'package:film_list/data/models/movie_model.dart';
import 'package:film_list/presentation/widgets/movie_list_card.dart';

/// A reusable horizontal movie section widget.
/// 
/// Displays a section title with a horizontal scrolling list of movies.
class MovieSection extends StatelessWidget {
  /// Title of the section
  final String title;

  /// List of movies to display
  final List<Movie> movies;

  /// Callback when a movie is tapped
  final ValueChanged<Movie> onMovieTap;

  /// Optional "See All" callback
  final VoidCallback? onSeeAllTap;

  /// Height of the movie cards
  final double cardHeight;

  const MovieSection({
    super.key,
    required this.title,
    required this.movies,
    required this.onMovieTap,
    this.onSeeAllTap,
    this.cardHeight = 200,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (onSeeAllTap != null)
                TextButton(
                  onPressed: onSeeAllTap,
                  child: const Text(
                    'See All',
                    style: TextStyle(color: Colors.amber),
                  ),
                ),
            ],
          ),
        ),
        // Horizontal movie list
        SizedBox(
          height: cardHeight,
          child: movies.isEmpty
              ? const Center(
                  child: Text(
                    'No movies available',
                    style: TextStyle(color: Colors.white54),
                  ),
                )
              : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: movies.length,
                  itemBuilder: (context, index) {
                    final movie = movies[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: MovieListCard(
                        movie: movie,
                        onTap: () => onMovieTap(movie),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
