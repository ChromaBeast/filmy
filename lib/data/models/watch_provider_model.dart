/// Model for a streaming/watch provider
class WatchProvider {
  final int providerId;
  final String providerName;
  final String? logoPath;
  final int displayPriority;

  const WatchProvider({
    required this.providerId,
    required this.providerName,
    this.logoPath,
    this.displayPriority = 0,
  });

  factory WatchProvider.fromJson(Map<String, dynamic> json) {
    return WatchProvider(
      providerId: json['provider_id'] as int,
      providerName: json['provider_name'] as String,
      logoPath: json['logo_path'] as String?,
      displayPriority: json['display_priority'] as int? ?? 0,
    );
  }

  /// Get full logo URL
  String? get fullLogoPath =>
      logoPath != null ? 'https://image.tmdb.org/t/p/w92$logoPath' : null;
}

/// Model for watch providers grouped by type
class WatchProviders {
  final String? link;
  final List<WatchProvider> flatrate; // Streaming
  final List<WatchProvider> rent;
  final List<WatchProvider> buy;
  final List<WatchProvider> free;

  const WatchProviders({
    this.link,
    this.flatrate = const [],
    this.rent = const [],
    this.buy = const [],
    this.free = const [],
  });

  factory WatchProviders.fromJson(Map<String, dynamic> json) {
    return WatchProviders(
      link: json['link'] as String?,
      flatrate:
          (json['flatrate'] as List<dynamic>?)
              ?.map((e) => WatchProvider.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      rent:
          (json['rent'] as List<dynamic>?)
              ?.map((e) => WatchProvider.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      buy:
          (json['buy'] as List<dynamic>?)
              ?.map((e) => WatchProvider.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      free:
          (json['free'] as List<dynamic>?)
              ?.map((e) => WatchProvider.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  /// Check if there are any providers available
  bool get hasProviders =>
      flatrate.isNotEmpty ||
      rent.isNotEmpty ||
      buy.isNotEmpty ||
      free.isNotEmpty;

  /// Get all providers combined (for display)
  List<WatchProvider> get allProviders => [
    ...flatrate,
    ...free,
    ...rent,
    ...buy,
  ];
}


         
         
         
         