// The elevation service backfills `<ele>` for GPX files that ship
// geometry only. Tests use a stub http client — no live network, so
// the suite stays fast and offline.

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:gpxr/models/gpx_models.dart';
import 'package:gpxr/services/elevation_service.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:latlong2/latlong.dart';

/// Builds a client that answers every batch with sequential heights,
/// recording the request bodies it saw.
MockClient _stubClient(List<String> capturedBodies, {double start = 300}) {
  var next = start;
  return MockClient((request) async {
    final lats = request.url.queryParameters['latitude'] ?? '';
    capturedBodies.add(lats);
    final count = lats.isEmpty ? 0 : lats.split(',').length;
    final results = List.generate(count, (_) => next++);
    return http.Response(
      jsonEncode({'elevation': results}),
      200,
      headers: {'content-type': 'application/json'},
    );
  });
}

GpxData _dataWithPoints(List<GpxTrackPoint> points) => GpxData(
  name: 'test',
  tracks: [
    GpxTrack(
      name: 't',
      segments: [GpxTrackSegment(points: points)],
    ),
  ],
);

void main() {
  group('ElevationService.lookup', () {
    // Regression: the first implementation used OpenTopoData, which
    // serves no `Access-Control-Allow-Origin` header. GPXR runs wholly
    // in the browser, so every lookup was blocked by CORS — the unit
    // tests passed against a mock while the real app failed. Open-Meteo
    // sends `Access-Control-Allow-Origin: *`, so pin the host here.
    test('calls a CORS-enabled elevation host', () async {
      final urls = <Uri>[];
      final client = MockClient((request) async {
        urls.add(request.url);
        return http.Response(
          jsonEncode({
            'elevation': [300.0],
          }),
          200,
        );
      });

      await ElevationService(client: client).lookup(const [LatLng(49.0, 18.0)]);

      expect(urls.single.host, 'api.open-meteo.com');
      expect(urls.single.queryParameters['latitude'], isNotNull);
      expect(urls.single.queryParameters['longitude'], isNotNull);
    });

    test('returns one elevation per point, in order', () async {
      final bodies = <String>[];
      final service = ElevationService(client: _stubClient(bodies));

      final result = await service.lookup(const [
        LatLng(49.0, 18.0),
        LatLng(49.1, 18.1),
      ]);

      expect(result, [300.0, 301.0]);
    });

    test('returns empty for empty input without calling the API', () async {
      final bodies = <String>[];
      final service = ElevationService(client: _stubClient(bodies));

      expect(await service.lookup(const []), isEmpty);
      expect(bodies, isEmpty);
    });

    test('splits large inputs into batches of 100', () async {
      final bodies = <String>[];
      final service = ElevationService(client: _stubClient(bodies));
      final points = List.generate(250, (i) => LatLng(49.0 + i / 1000, 18.0));

      final result = await service.lookup(points);

      expect(result, hasLength(250));
      expect(bodies, hasLength(3));
      expect(bodies[0].split(','), hasLength(100));
      expect(bodies[2].split(','), hasLength(50));
    });

    test('reports progress after each batch', () async {
      final bodies = <String>[];
      final service = ElevationService(client: _stubClient(bodies));
      final points = List.generate(150, (i) => LatLng(49.0 + i / 1000, 18.0));

      final progress = <int>[];
      await service.lookup(points, onProgress: (done, _) => progress.add(done));

      expect(progress, [100, 150]);
    });

    test('maps null/absent elevations to null rather than failing', () async {
      final client = MockClient(
        (request) async => http.Response(
          jsonEncode({
            'elevation': [null, 412.5],
          }),
          200,
        ),
      );
      final service = ElevationService(client: client);

      final result = await service.lookup(const [
        LatLng(49.0, 18.0),
        LatLng(49.1, 18.1),
      ]);

      expect(result, [null, 412.5]);
    });

    // A 100km course is ~32 batches; Open-Meteo's free tier throttles
    // bursts, so one 429 must not abandon the whole lookup.
    test('retries a throttled batch instead of giving up', () async {
      var calls = 0;
      final client = MockClient((request) async {
        calls++;
        if (calls == 1) return http.Response('slow down', 429);
        return http.Response(
          jsonEncode({
            'elevation': [512.0],
          }),
          200,
        );
      });

      final result = await ElevationService(
        client: client,
      ).lookup(const [LatLng(49.0, 18.0)]);

      expect(result, [512.0]);
      expect(calls, 2);
    });

    test('throws a readable error on persistent rate limiting', () async {
      final client = MockClient(
        (request) async => http.Response('slow down', 429),
      );
      final service = ElevationService(client: client);

      expect(
        () => service.lookup(const [LatLng(49.0, 18.0)]),
        throwsA(
          isA<ElevationException>().having(
            (e) => e.message,
            'message',
            contains('rate limit'),
          ),
        ),
      );
    });

    test('throws when the service reports an error payload', () async {
      final client = MockClient(
        (request) async => http.Response(
          jsonEncode({
            'error': true,
            'reason': 'latitude must not exceed 100 coordinates',
          }),
          200,
        ),
      );
      final service = ElevationService(client: client);

      expect(
        () => service.lookup(const [LatLng(49.0, 18.0)]),
        throwsA(
          isA<ElevationException>().having(
            (e) => e.message,
            'message',
            contains('100 coordinates'),
          ),
        ),
      );
    });
  });

  group('ElevationService.fillMissingElevations', () {
    test('fills points that have no elevation', () async {
      final bodies = <String>[];
      final service = ElevationService(client: _stubClient(bodies));
      final data = _dataWithPoints([
        GpxTrackPoint(latLng: const LatLng(49.0, 18.0)),
        GpxTrackPoint(latLng: const LatLng(49.1, 18.1)),
      ]);

      final filled = await service.fillMissingElevations(data);
      final points = filled.tracks.first.allPoints;

      expect(points.map((p) => p.elevation), [300.0, 301.0]);
    });

    test('leaves existing elevation alone by default', () async {
      final bodies = <String>[];
      final service = ElevationService(client: _stubClient(bodies));
      final data = _dataWithPoints([
        GpxTrackPoint(latLng: const LatLng(49.0, 18.0), elevation: 999),
        GpxTrackPoint(latLng: const LatLng(49.1, 18.1)),
      ]);

      final filled = await service.fillMissingElevations(data);
      final points = filled.tracks.first.allPoints;

      expect(points[0].elevation, 999.0);
      expect(points[1].elevation, 300.0);
      // Only the missing point should have been looked up.
      expect(bodies.single.split(','), hasLength(1));
    });

    test('overwrite: true replaces existing elevation', () async {
      final bodies = <String>[];
      final service = ElevationService(client: _stubClient(bodies));
      final data = _dataWithPoints([
        GpxTrackPoint(latLng: const LatLng(49.0, 18.0), elevation: 999),
      ]);

      final filled = await service.fillMissingElevations(data, overwrite: true);

      expect(filled.tracks.first.allPoints.single.elevation, 300.0);
    });

    test('preserves point identity so selection survives the fill', () async {
      final bodies = <String>[];
      final service = ElevationService(client: _stubClient(bodies));
      final original = GpxTrackPoint(latLng: const LatLng(49.0, 18.0));
      final data = _dataWithPoints([original]);

      final filled = await service.fillMissingElevations(data);

      expect(filled.tracks.first.allPoints.single.id, original.id);
    });

    // A 100km course is dozens of batches. If the service starts
    // throttling near the end, the batches that already succeeded must
    // survive — a mostly-complete profile beats no profile.
    test('keeps elevations resolved before a late failure', () async {
      var calls = 0;
      final client = MockClient((request) async {
        calls++;
        // First batch succeeds; everything after is permanently 429.
        if (calls == 1) {
          final lats = request.url.queryParameters['latitude']!.split(',');
          return http.Response(
            jsonEncode({'elevation': List.filled(lats.length, 700.0)}),
            200,
          );
        }
        return http.Response('slow down', 429);
      });
      final points = List.generate(150, (i) => LatLng(49.0 + i / 1000, 18.0));
      final data = _dataWithPoints(
        points.map((p) => GpxTrackPoint(latLng: p)).toList(),
      );

      final filled = await ElevationService(
        client: client,
      ).fillMissingElevations(data);

      final withEle = filled.tracks.first.allPoints
          .where((p) => p.elevation != null)
          .length;
      expect(withEle, 100, reason: 'first batch should survive the failure');
      expect(filled.tracks.first.allPoints.first.elevation, 700.0);
    });

    test('makes no request when nothing is missing', () async {
      final bodies = <String>[];
      final service = ElevationService(client: _stubClient(bodies));
      final data = _dataWithPoints([
        GpxTrackPoint(latLng: const LatLng(49.0, 18.0), elevation: 500),
      ]);

      await service.fillMissingElevations(data);

      expect(bodies, isEmpty);
    });
  });
}
