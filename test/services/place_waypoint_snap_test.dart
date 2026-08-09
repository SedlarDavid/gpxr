// Adding a waypoint from a place search is only useful if the result
// lands where the place actually is. These tests pin the two halves of
// that contract: places beside the route get pulled onto it (so they
// carry a track distance and export as course points), while places
// genuinely far from the route keep their real coordinates instead of
// being dragged onto a spot that does not exist.
//
// Browser-only: GpxProvider reads localStorage through `package:web`,
// so it needs `dart:js_interop` and cannot run on the VM. Run with
// `--platform chrome`.
@Tags(['browser', 'skip_very_good_optimization'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:gpxr/models/gpx_models.dart';
import 'package:gpxr/providers/gpx_provider.dart';
import 'package:latlong2/latlong.dart';

/// A straight west-to-east course at a constant latitude, so offsets in
/// latitude are pure perpendicular distance from the track.
const _course = '''
<?xml version="1.0" encoding="UTF-8"?>
<gpx xmlns="http://www.topografix.com/GPX/1/1" version="1.1" creator="test">
  <trk><name>straight</name><trkseg>
    <trkpt lat="49.0000" lon="13.6000"><ele>800</ele></trkpt>
    <trkpt lat="49.0000" lon="13.6100"><ele>820</ele></trkpt>
    <trkpt lat="49.0000" lon="13.6200"><ele>840</ele></trkpt>
  </trkseg></trk>
</gpx>
''';

GpxProvider _loaded() => GpxProvider()..loadFromString(_course, 'course.gpx');

void main() {
  group('addWaypointAtPlace', () {
    test('snaps a place beside the route onto the track', () {
      final provider = _loaded();
      // ~0.0003 deg latitude ≈ 33 m off the line: well inside the 120 m
      // snap tolerance.
      final wpt = provider.addWaypointAtPlace(
        const LatLng(49.0003, 13.6100),
        name: 'Studánka',
        type: WaypointType.water,
      );

      expect(wpt, isNotNull);
      // Pulled onto the polyline latitude.
      expect(wpt!.latLng.latitude, closeTo(49.0000, 1e-4));
      // Carries a distance along the track, so FIT export can promote it.
      expect(wpt.trackDistance, isNotNull);
      expect(wpt.elevation, isNotNull);
      expect(wpt.name, 'Studánka');
      expect(wpt.type, WaypointType.water);
    });

    test('keeps the real position of a place far from the route', () {
      final provider = _loaded();
      // ~0.0090 deg latitude ≈ 1 km off the line — a real detour, not a
      // tracing error. Moving it onto the track would invent a location.
      const realPosition = LatLng(49.0090, 13.6100);
      final wpt = provider.addWaypointAtPlace(
        realPosition,
        name: 'Distant spring',
      );

      expect(wpt, isNotNull);
      expect(wpt!.latLng.latitude, closeTo(realPosition.latitude, 1e-9));
      expect(wpt.latLng.longitude, closeTo(realPosition.longitude, 1e-9));
      // No track distance: it is not on the track.
      expect(wpt.trackDistance, isNull);
    });

    test('records the place region as the description', () {
      final provider = _loaded();
      final wpt = provider.addWaypointAtPlace(
        const LatLng(49.0000, 13.6100),
        name: 'Bufet',
        description: 'Stachy, Česko',
      );

      expect(wpt!.description, 'Stachy, Česko');
    });

    test('returns null when no file is loaded', () {
      expect(
        GpxProvider().addWaypointAtPlace(
          const LatLng(49.0, 13.6),
          name: 'nowhere',
        ),
        isNull,
      );
    });
  });

  group('trackInfoForPosition', () {
    test('reports on-track for a nearby place with its distance', () {
      final provider = _loaded();
      final info = provider.trackInfoForPosition(
        const LatLng(49.0003, 13.6100),
      );

      expect(info, isNotNull);
      expect(info!.onTrack, isTrue);
      expect(info.offsetMeters, lessThan(GpxProvider.snapTolerance));
      // Midpoint of the course, so roughly half its length along.
      expect(info.distance, greaterThan(0));
    });

    test('reports the offset for a place away from the route', () {
      final provider = _loaded();
      final info = provider.trackInfoForPosition(
        const LatLng(49.0090, 13.6100),
      );

      expect(info, isNotNull);
      expect(info!.onTrack, isFalse);
      // ~1 km off — this is the number the picker warns with.
      expect(info.offsetMeters, greaterThan(900));
      expect(info.offsetMeters, lessThan(1100));
    });

    test('returns null with no track to project onto', () {
      expect(
        GpxProvider().trackInfoForPosition(const LatLng(49.0, 13.6)),
        isNull,
      );
    });
  });

  group('searchAnchor', () {
    test('prefers the live map centre once the map has moved', () {
      final provider = _loaded();
      provider.mapCenter = const LatLng(50.1, 14.4);

      expect(provider.searchAnchor(), const LatLng(50.1, 14.4));
    });

    test('falls back to the middle of the track', () {
      final provider = _loaded();

      final anchor = provider.searchAnchor();
      expect(anchor, isNotNull);
      expect(anchor!.latitude, closeTo(49.0, 1e-6));
      expect(anchor.longitude, closeTo(13.61, 1e-3));
    });

    test('is null when there is nothing to anchor to', () {
      expect(GpxProvider().searchAnchor(), isNull);
    });
  });
}
