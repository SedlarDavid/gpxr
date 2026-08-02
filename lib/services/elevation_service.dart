import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

import '../models/gpx_models.dart';

/// Fills in missing `<ele>` data by sampling a public digital elevation
/// model (DEM).
///
/// Plenty of GPX files in the wild carry geometry but no elevation at
/// all — map-software exports (OCAD/SHOCart), hand-drawn routes, and
/// most `<rte>`-only race courses. Without elevation the profile chart,
/// climb/descent detection and FIT course export have nothing to work
/// with, so we offer to look the terrain height up per point.
///
/// Uses Open-Meteo's elevation API (Copernicus DEM 90m), which needs no
/// API key. Coordinates are sent to that third-party host — callers
/// should make that clear to the user before starting a lookup.
///
/// Open-Meteo is picked specifically because it answers with
/// `Access-Control-Allow-Origin: *`. GPXR runs entirely in the browser,
/// so a DEM host without CORS headers (OpenTopoData, for one) has its
/// requests blocked by the browser and cannot be used without a proxy.
class ElevationService {
  ElevationService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static const String _endpoint = 'https://api.open-meteo.com/v1/elevation';

  /// Open-Meteo rejects requests carrying more than 100 coordinates.
  static const int _batchSize = 100;

  /// Small gap between batches so a long course doesn't hammer the
  /// service in one burst. Open-Meteo's free tier meters an *hourly*
  /// quota per IP rather than a per-second rate, so pacing beyond this
  /// buys nothing — once the hour's budget is gone, only waiting helps.
  /// That case surfaces to the user as a "rate limit" message.
  static const Duration _throttle = Duration(milliseconds: 400);

  /// How many times a throttled batch is retried before giving up.
  /// Kept small on purpose: a 429 here usually means the hourly quota
  /// is spent, which no amount of waiting inside one session fixes.
  /// Retries only cover a brief burst-limit blip.
  static const int _maxRetries = 2;

  /// Base backoff after a 429; grows linearly per attempt.
  static const Duration _retryBackoff = Duration(milliseconds: 900);

  /// Looks up terrain elevation for [points].
  ///
  /// Returns a list the same length and order as [points]; entries the
  /// DEM has no data for (sea, gaps in coverage) come back as null.
  /// [onProgress] is called with (completed, total) after each batch so
  /// callers can drive a progress indicator — a 3000-point course is
  /// ~32 batches.
  Future<List<double?>> lookup(
    List<LatLng> points, {
    void Function(int done, int total)? onProgress,
  }) async {
    if (points.isEmpty) return [];

    final results = <double?>[];
    for (int start = 0; start < points.length; start += _batchSize) {
      final end = (start + _batchSize).clamp(0, points.length);
      final batch = points.sublist(start, end);

      // Pace between batches, not before the first one.
      if (start > 0) await Future<void>.delayed(_throttle);

      try {
        results.addAll(await _lookupBatchWithRetry(batch));
      } on ElevationException catch (e) {
        // Carry the batches that already succeeded so the caller can
        // still use a partial profile.
        throw ElevationException(e.message, partial: results);
      }
      onProgress?.call(results.length, points.length);
    }
    return results;
  }

  /// Runs one batch, backing off and retrying when the service answers
  /// 429. A long course issues dozens of batches, and a single throttled
  /// response would otherwise abandon the whole lookup.
  Future<List<double?>> _lookupBatchWithRetry(List<LatLng> batch) async {
    for (int attempt = 0; ; attempt++) {
      try {
        return await _lookupBatch(batch);
      } on ElevationException catch (e) {
        final throttled = e.message.contains('rate limit');
        if (!throttled || attempt >= _maxRetries) rethrow;
        await Future<void>.delayed(_retryBackoff * (attempt + 1));
      }
    }
  }

  Future<List<double?>> _lookupBatch(List<LatLng> batch) async {
    final uri = Uri.parse(_endpoint).replace(
      queryParameters: {
        'latitude': batch.map((p) => p.latitude.toStringAsFixed(6)).join(','),
        'longitude': batch.map((p) => p.longitude.toStringAsFixed(6)).join(','),
      },
    );

    final http.Response response;
    try {
      response = await _client.get(uri);
    } catch (e) {
      throw ElevationException('Could not reach the elevation service: $e');
    }

    if (response.statusCode == 429) {
      // Open-Meteo's free tier caps requests per IP per hour, so the
      // honest advice is to come back later, not to retry immediately.
      throw const ElevationException(
        'Elevation service rate limit reached — the free hourly quota is '
        'used up, try again later',
      );
    }
    if (response.statusCode != 200) {
      throw ElevationException(
        'Elevation service returned HTTP ${response.statusCode}',
      );
    }

    final Map<String, dynamic> decoded;
    try {
      decoded = jsonDecode(response.body) as Map<String, dynamic>;
    } catch (e) {
      throw ElevationException('Elevation response was malformed: $e');
    }

    // Open-Meteo signals failures with `{"error": true, "reason": "..."}`.
    if (decoded['error'] == true) {
      throw ElevationException(
        'Elevation service error: ${decoded['reason'] ?? 'unknown'}',
      );
    }

    final rawResults = decoded['elevation'];
    if (rawResults is! List) {
      throw const ElevationException('Elevation response had no results');
    }

    return rawResults
        .map<double?>((v) => v is num ? v.toDouble() : null)
        .toList();
  }

  /// Returns a copy of [data] with terrain elevation applied to every
  /// track point. Points that already carry elevation are left alone
  /// unless [overwrite] is true, so this can safely top up a file with
  /// partial data.
  ///
  /// Only track points are filled — waypoint elevations are derived
  /// from the track when the profile is rendered.
  Future<GpxData> fillMissingElevations(
    GpxData data, {
    bool overwrite = false,
    void Function(int done, int total)? onProgress,
  }) async {
    // Collect the points that actually need a lookup, remembering where
    // each one lives so we can write the answer back in place.
    final targets = <({GpxTrackSegment segment, int index})>[];
    for (final track in data.tracks) {
      for (final segment in track.segments) {
        for (int i = 0; i < segment.points.length; i++) {
          if (overwrite || segment.points[i].elevation == null) {
            targets.add((segment: segment, index: i));
          }
        }
      }
    }

    if (targets.isEmpty) return data;

    final coords = targets
        .map((t) => t.segment.points[t.index].latLng)
        .toList();

    // Keep whatever the lookup managed before it failed. On a long
    // course a late rate-limit would otherwise throw away thirty
    // successful batches, and a mostly-complete profile is far more
    // useful than none at all.
    var elevations = <double?>[];
    try {
      elevations = await lookup(coords, onProgress: onProgress);
    } on ElevationException catch (e) {
      if (e.partial.isEmpty) rethrow;
      elevations = e.partial;
    }

    for (int i = 0; i < targets.length && i < elevations.length; i++) {
      final ele = elevations[i];
      if (ele == null) continue;
      final target = targets[i];
      final old = target.segment.points[target.index];
      target.segment.points[target.index] = GpxTrackPoint(
        id: old.id,
        latLng: old.latLng,
        elevation: ele,
        time: old.time,
      );
    }

    return data;
  }
}

class ElevationException implements Exception {
  const ElevationException(this.message, {this.partial = const []});

  final String message;

  /// Elevations resolved before the failure, in point order. Lets a
  /// caller keep a partially-filled profile instead of losing every
  /// batch that already succeeded.
  final List<double?> partial;

  @override
  String toString() => message;
}
