import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:film_list/core/constants/api_constants.dart';
import 'package:film_list/data/models/movie_model.dart';

/// A compact movie card for horizontal list display.
/// 
/// Shows movie poster with title and rating overlay.
class MovieListCard extends StatelessWidget {
  /// The movie to display
  final Movie movie;

  /// Callback when the card is tapped
  final VoidCallback? onTap;

  /// Width of the card
  final double width;

  const MovieListCard({
    super.key,
    required this.movie,
    this.onTap,
    this.width = 130,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Poster image
              _buildPosterImage(),
              // Gradient overlay
              _buildGradientOverlay(),
              // Rating badge
              _buildRatingBadge(),
              // Title at bottom
              _buildTitle(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPosterImage() {
    if (movie.posterPath == null) {
      return Container(
        color: const Color(0xFF2A2A4A),
        child: const Center(
          child: Icon(
            Icons.movie_outlined,
            color: Colors.white38,
            size: 40,
          ),
        ),
      );
    }

    return CachedNetworkImage(
      imageUrl: ApiConstants.posterPath(movie.posterPath!),
      fit: BoxFit.cover,
      placeholder: (context, url) => Container(
        color: const Color(0xFF2A2A4A),
        child: const Center(
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: Colors.amber,
          ),
        ),
      ),
      errorWidget: (context, url, error) => Container(
        color: const Color(0xFF2A2A4A),
        child: const Center(
          child: Icon(
            Icons.broken_image_outlined,
            color: Colors.white38,
            size: 40,
          ),
        ),
      ),
    );
  }

  Widget _buildGradientOverlay() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              Colors.black.withValues(alpha: 0.8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRatingBadge() {
    return Positioned(
      top: 8,
      right: 8,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.7),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.star_rounded,
              color: Colors.amber,
              size: 14,
            ),
            const SizedBox(width: 2),
            Text(
              movie.voteAverage.toStringAsFixed(1),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Positioned(
      bottom: 8,
      left: 8,
      right: 8,
      child: Text(
        movie.title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
