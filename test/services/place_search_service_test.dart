// Place search turns a typed name into surveyed coordinates via
// Mapy.com's suggest API. Tests use a stub http client — no live
// network, so the suite stays fast and offline.

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:gpxr/services/place_search_service.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:latlong2/latlong.dart';

/// One `items[]` entry shaped like the real API response.
Map<String, dynamic> _item({
  required String name,
  required double lat,
  required double lon,
  String label = 'Studánka, pramen',
  String location = 'Praha - Smíchov, Česko',
  String type = 'poi',
}) => {
  'name': name,
  'label': label,
  'location': location,
  'position': {'lon': lon, 'lat': lat},
  'type': type,
};

MockClient _stubClient(
  Object body, {
  int status = 200,
  List<Uri>? capturedUris,
}) {
  return MockClient((request) async {
    capturedUris?.add(request.url);
    return http.Response(
      body is String ? body : jsonEncode(body),
      status,
      headers: {'content-type': 'application/json'},
    );
  });
}

void main() {
  group('PlaceSearchService', () {
    test('parses suggestions into coordinates', () async {
      final service = PlaceSearchService(
        apiKey: 'k',
        client: _stubClient({
          'items': [
            _item(name: 'Studánka Kinská', lat: 50.07888, lon: 14.40035),
            _item(name: 'Pramen Kinská II', lat: 50.07803, lon: 14.4001),
          ],
        }),
      );

      final results = await service.search(
        'studanka',
        near: const LatLng(50.08, 14.4),
      );

      expect(results, hasLength(2));
      expect(results.first.name, 'Studánka Kinská');
      expect(results.first.position.latitude, closeTo(50.07888, 1e-6));
      expect(results.first.position.longitude, closeTo(14.40035, 1e-6));
      expect(results.first.label, 'Studánka, pramen');
      expect(results.first.isPoi, isTrue);
    });

    test(
      'sends preferNear as lon,lat and passes query, lang and key',
      () async {
        final uris = <Uri>[];
        final service = PlaceSearchService(
          apiKey: 'secret-key',
          client: _stubClient({'items': []}, capturedUris: uris),
        );

        await service.search(
          'rozhledna',
          near: const LatLng(49.05, 13.6),
          lang: 'cs',
        );

        expect(uris, hasLength(1));
        final params = uris.single.queryParameters;
        expect(params['query'], 'rozhledna');
        expect(params['lang'], 'cs');
        expect(params['apikey'], 'secret-key');
        // Mapy takes lon first — reversing this silently searches the
        // wrong hemisphere, so it is worth pinning down.
        expect(params['preferNear'], '13.600000,49.050000');
      },
    );

    test('collapses duplicate results at the same place', () async {
      final service = PlaceSearchService(
        apiKey: 'k',
        client: _stubClient({
          'items': [
            _item(name: 'Hospoda U Krámu', lat: 49.0546, lon: 13.5630),
            _item(name: 'Hospoda U Krámu', lat: 49.0546, lon: 13.5630),
            _item(name: 'U Hudečků', lat: 49.0853, lon: 13.6425),
          ],
        }),
      );

      final results = await service.search(
        'hospoda',
        near: const LatLng(49.05, 13.6),
      );

      expect(results.map((r) => r.name), ['Hospoda U Krámu', 'U Hudečků']);
    });

    test('skips entries without usable coordinates or name', () async {
      final service = PlaceSearchService(
        apiKey: 'k',
        client: _stubClient({
          'items': [
            {'name': 'No position here', 'type': 'poi'},
            {
              'name': '',
              'position': {'lat': 1.0, 'lon': 2.0},
            },
            _item(name: 'Good one', lat: 49.0, lon: 13.0),
          ],
        }),
      );

      final results = await service.search('x', near: const LatLng(49.0, 13.0));

      expect(results, hasLength(1));
      expect(results.single.name, 'Good one');
    });

    test('flags administrative areas as not POIs', () async {
      final service = PlaceSearchService(
        apiKey: 'k',
        client: _stubClient({
          'items': [
            _item(
              name: 'Karlova Studánka',
              lat: 50.0732,
              lon: 17.3067,
              type: 'regional.municipality',
            ),
          ],
        }),
      );

      final results = await service.search(
        'studanka',
        near: const LatLng(50.0, 17.0),
      );

      expect(results.single.isPoi, isFalse);
    });

    test('returns empty without calling the API for a blank query', () async {
      final uris = <Uri>[];
      final service = PlaceSearchService(
        apiKey: 'k',
        client: _stubClient({'items': []}, capturedUris: uris),
      );

      expect(await service.search('   ', near: const LatLng(0, 0)), isEmpty);
      expect(uris, isEmpty);
    });

    test('reports a missing API key instead of calling out', () async {
      final uris = <Uri>[];
      final service = PlaceSearchService(
        apiKey: '',
        client: _stubClient({'items': []}, capturedUris: uris),
      );

      expect(service.isConfigured, isFalse);
      expect(
        () => service.search('x', near: const LatLng(0, 0)),
        throwsA(isA<PlaceSearchException>()),
      );
      expect(uris, isEmpty);
    });

    test('surfaces a rejected key distinctly from other failures', () async {
      final service = PlaceSearchService(
        apiKey: 'bad',
        client: _stubClient('{}', status: 401),
      );

      await expectLater(
        service.search('x', near: const LatLng(0, 0)),
        throwsA(
          isA<PlaceSearchException>().having(
            (e) => e.message,
            'message',
            contains('key'),
          ),
        ),
      );
    });

    test('surfaces rate limiting', () async {
      final service = PlaceSearchService(
        apiKey: 'k',
        client: _stubClient('{}', status: 429),
      );

      await expectLater(
        service.search('x', near: const LatLng(0, 0)),
        throwsA(
          isA<PlaceSearchException>().having(
            (e) => e.message,
            'message',
            contains('rate limit'),
          ),
        ),
      );
    });

    test('surfaces malformed responses', () async {
      final service = PlaceSearchService(
        apiKey: 'k',
        client: _stubClient('not json at all'),
      );

      await expectLater(
        service.search('x', near: const LatLng(0, 0)),
        throwsA(isA<PlaceSearchException>()),
      );
    });

    test('tolerates a response with no items array', () async {
      final service = PlaceSearchService(
        apiKey: 'k',
        client: _stubClient({'locality': []}),
      );

      expect(await service.search('x', near: const LatLng(0, 0)), isEmpty);
    });

    test('wraps transport failures', () async {
      final service = PlaceSearchService(
        apiKey: 'k',
        client: MockClient((_) async => throw Exception('offline')),
      );

      await expectLater(
        service.search('x', near: const LatLng(0, 0)),
        throwsA(isA<PlaceSearchException>()),
      );
    });
  });
}
