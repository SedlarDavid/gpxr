import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

/// Looks up places and POIs by name through Mapy.com's suggest API.
///
/// Adding a waypoint by clicking the map demands the user already knows
/// where the feature is; adding one by distance trusts the organiser's
/// km figure, which drifts by hundreds of meters whenever the published
/// route was traced sloppily. Searching by name sidesteps both: the POI
/// comes back with its surveyed coordinates, and GPXR back-computes the
/// distance along the track from that.
///
/// The same `MAPY_API_KEY` that authorises the outdoor tile layer covers
/// this endpoint, so no extra credential is needed. When the key is
/// absent the caller should hide the feature instead of calling in.
///
/// Mapy answers with `Access-Control-Allow-Origin` echoing the caller's
/// origin. GPXR runs entirely in the browser, so an endpoint without
/// CORS headers could not be used here without a proxy.
class PlaceSearchService {
  PlaceSearchService({http.Client? client, String? apiKey})
    : _client = client ?? http.Client(),
      _apiKey = apiKey ?? _envKey;

  final http.Client _client;
  final String _apiKey;

  static const String _envKey = String.fromEnvironment('MAPY_API_KEY');

  static const String _endpoint = 'https://api.mapy.com/v1/suggest';

  /// Suggestions requested per query. Mapy ranks by relevance blended
  /// with proximity, so the interesting hits are all near the top; a
  /// longer list only makes the picker harder to scan.
  static const int _limit = 8;

  /// Whether a usable API key was supplied. Callers gate the UI on this
  /// so the search entry point never appears in a build that cannot
  /// answer a query.
  bool get isConfigured => _apiKey.isNotEmpty;

  /// Searches for [query], biasing results toward [near].
  ///
  /// The bias is what makes the feature reliable on a race course:
  /// "studánka" unbiased returns municipalities scattered across the
  /// country, while the same word biased to the Šumava returns the
  /// springs actually beside the route. Callers pass the current map
  /// centre, so panning the map re-targets the search the way the user
  /// already expects.
  ///
  /// [lang] selects the language of the returned labels. Returns an
  /// empty list for a blank query rather than issuing a request.
  Future<List<PlaceSuggestion>> search(
    String query, {
    required LatLng near,
    String lang = 'en',
  }) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return [];
    if (!isConfigured) {
      throw const PlaceSearchException('Mapy.com API key is not configured');
    }

    final uri = Uri.parse(_endpoint).replace(
      queryParameters: {
        'query': trimmed,
        'lang': lang,
        'limit': '$_limit',
        // Mapy expects lon,lat here — the opposite order from LatLng.
        'preferNear':
            '${near.longitude.toStringAsFixed(6)},'
            '${near.latitude.toStringAsFixed(6)}',
        'apikey': _apiKey,
      },
    );

    final http.Response response;
    try {
      response = await _client.get(uri);
    } catch (e) {
      throw PlaceSearchException('Could not reach Mapy.com: $e');
    }

    if (response.statusCode == 401 || response.statusCode == 403) {
      throw const PlaceSearchException('Mapy.com rejected the API key');
    }
    if (response.statusCode == 429) {
      throw const PlaceSearchException('Mapy.com rate limit reached');
    }
    if (response.statusCode != 200) {
      throw PlaceSearchException('Mapy.com error ${response.statusCode}');
    }

    final Map<String, dynamic> body;
    try {
      body = jsonDecode(response.body) as Map<String, dynamic>;
    } catch (e) {
      throw const PlaceSearchException('Mapy.com returned malformed data');
    }

    final items = body['items'];
    if (items is! List) return [];

    final results = <PlaceSuggestion>[];
    final seen = <String>{};
    for (final item in items) {
      if (item is! Map) continue;
      final suggestion = PlaceSuggestion.tryParse(item.cast<String, dynamic>());
      if (suggestion == null) continue;
      // Mapy occasionally returns the same POI twice (a pub indexed
      // under two categories, for one). Collapse on name + rounded
      // position so the picker never shows a visually identical row.
      final key =
          '${suggestion.name}|'
          '${suggestion.position.latitude.toStringAsFixed(5)}|'
          '${suggestion.position.longitude.toStringAsFixed(5)}';
      if (!seen.add(key)) continue;
      results.add(suggestion);
    }
    return results;
  }

  void dispose() => _client.close();
}

/// One place returned by the suggest API.
class PlaceSuggestion {
  const PlaceSuggestion({
    required this.name,
    required this.label,
    required this.location,
    required this.position,
    required this.type,
  });

  /// Display name of the place, e.g. "Studánka Kinská".
  final String name;

  /// Category description, e.g. "Studánka, pramen". May be empty.
  final String label;

  /// Human-readable region, e.g. "Praha - Smíchov, Česko". May be empty.
  final String location;

  /// Surveyed position of the place.
  final LatLng position;

  /// Mapy's own type discriminator — `poi`, `regional.municipality`,
  /// `regional.street` and so on. Exposed so the UI can tell a precise
  /// POI apart from a whole village.
  final String type;

  /// True when this result is a specific point of interest rather than
  /// an administrative area. A municipality's coordinates land on the
  /// village centre, which is rarely the exact spot a runner means.
  bool get isPoi => type == 'poi';

  /// Parses one `items[]` entry, returning null when it lacks the
  /// coordinates that make it useful as a waypoint.
  static PlaceSuggestion? tryParse(Map<String, dynamic> json) {
    final position = json['position'];
    if (position is! Map) return null;
    final lat = (position['lat'] as num?)?.toDouble();
    final lon = (position['lon'] as num?)?.toDouble();
    if (lat == null || lon == null) return null;
    final name = (json['name'] as String?)?.trim() ?? '';
    if (name.isEmpty) return null;
    return PlaceSuggestion(
      name: name,
      label: (json['label'] as String?)?.trim() ?? '',
      location: (json['location'] as String?)?.trim() ?? '',
      position: LatLng(lat, lon),
      type: (json['type'] as String?) ?? '',
    );
  }
}

/// Raised when a place search cannot be completed.
class PlaceSearchException implements Exception {
  const PlaceSearchException(this.message);

  final String message;

  @override
  String toString() => message;
}
