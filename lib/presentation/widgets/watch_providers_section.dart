import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:film_list/core/di/service_locator.dart';
import 'package:film_list/data/models/watch_provider_model.dart';
import 'package:film_list/data/repositories/movie_repository.dart';

/// A widget that displays where to watch a movie (streaming, rent, buy).
class WatchProvidersSection extends StatefulWidget {
  final int movieId;
  final String countryCode;

  const WatchProvidersSection({
    super.key,
    required this.movieId,
    this.countryCode = 'IN',
  });

  @override
  State<WatchProvidersSection> createState() => _WatchProvidersSectionState();
}

class _WatchProvidersSectionState extends State<WatchProvidersSection> {
  WatchProviders? _providers;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProviders();
  }

  Future<void> _loadProviders() async {
    try {
      final repository = getIt<MovieRepository>();
      final providers = await repository.getWatchProviders(
        widget.movieId,
        countryCode: widget.countryCode,
      );
      if (mounted) {
        setState(() {
          _providers = providers;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Center(
          child: CircularProgressIndicator(color: Colors.amber, strokeWidth: 2),
        ),
      );
    }

    if (_providers == null || !_providers!.hasProviders) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section title
          const Text(
            'Available on',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 16),

          // Streaming
          if (_providers!.flatrate.isNotEmpty)
            _buildProviderRow(
              label: 'STREAM',
              providers: _providers!.flatrate,
              color: const Color(0xFF4ADE80),
            ),

          // Free
          if (_providers!.free.isNotEmpty)
            _buildProviderRow(
              label: 'FREE',
              providers: _providers!.free,
              color: const Color(0xFF22D3EE),
            ),

          // Rent
          if (_providers!.rent.isNotEmpty)
            _buildProviderRow(
              label: 'RENT',
              providers: _providers!.rent,
              color: const Color(0xFFFBBF24),
            ),

          // Buy
          if (_providers!.buy.isNotEmpty)
            _buildProviderRow(
              label: 'BUY',
              providers: _providers!.buy,
              color: const Color(0xFF60A5FA),
            ),

          // Attribution link
          if (_providers!.link != null)
            GestureDetector(
              onTap: () => _openLink(_providers!.link!),
              child: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'View all options →',
                  style: TextStyle(
                    color: Colors.amber.shade300,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildProviderRow({
    required String label,
    required List<WatchProvider> providers,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Label badge
          Container(
            width: 56,
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
          ),
          // Provider logos
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: providers.map((p) => _buildProviderLogo(p)).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProviderLogo(WatchProvider provider) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: GestureDetector(
        onTap: () {
          if (_providers?.link != null) {
            _openLink(_providers!.link!);
          }
        },
        child: Tooltip(
          message: 'Tap to view ${provider.providerName}',
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.4),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: provider.fullLogoPath != null
                  ? CachedNetworkImage(
                      imageUrl: provider.fullLogoPath!,
                      fit: BoxFit.cover,
                      placeholder: (_, __) => _logoPlaceholder(provider),
                      errorWidget: (_, __, ___) => _logoPlaceholder(provider),
                    )
                  : _logoPlaceholder(provider),
            ),
          ),
        ),
      ),
    );
  }

  Widget _logoPlaceholder(WatchProvider provider) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.grey.shade700, Colors.grey.shade800],
        ),
      ),
      child: Center(
        child: Text(
          provider.providerName.isNotEmpty ? provider.providerName[0] : '?',
          style: const TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
    );
  }

  Future<void> _openLink(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
