// Route-only GPX files (`<rte>`/`<rtept>`, no `<trk>`) are what OCAD /
// SHOCart map exports and many race organizers hand out. They parsed
// fine but rendered nothing, because the map, elevation profile and
// FIT/TCX exporters all walk `GpxData.tracks` — which stayed empty.
//
// The fixture mirrors the structure of a real race export: GPX 1.1,
// OCAD creator string, a single `<rte>` whose points carry no `<ele>`.

import 'package:flutter_test/flutter_test.dart';
import 'package:gpxr/services/gpx_parser.dart';

const _routeOnlyGpx = '''
<?xml version="1.0" encoding="UTF-8" standalone="no" ?>
<gpx xmlns="http://www.topografix.com/GPX/1/1"
creator="OCAD Verze 11.5.9" version="1.1">
  <metadata>
    <name>Route only export</name>
  </metadata>
  <rte>
    <name> rte1 </name>
    <rtept lat="49.47696879" lon="18.04320007"><name> rte1_0 </name></rtept>
    <rtept lat="49.47697922" lon="18.04314551"><name> rte1_1 </name></rtept>
    <rtept lat="49.47701550" lon="18.04313395"><name> rte1_2 </name></rtept>
  </rte>
</gpx>
''';

const _trackAndRouteGpx = '''
<?xml version="1.0" encoding="UTF-8" standalone="no" ?>
<gpx xmlns="http://www.topografix.com/GPX/1/1" version="1.1">
  <trk>
    <name>real track</name>
    <trkseg>
      <trkpt lat="49.0" lon="18.0"><ele>300</ele></trkpt>
      <trkpt lat="49.001" lon="18.001"><ele>310</ele></trkpt>
    </trkseg>
  </trk>
  <rte>
    <name>a plan, not the course</name>
    <rtept lat="50.0" lon="17.0"></rtept>
  </rte>
</gpx>
''';

void main() {
  group('route-only GPX', () {
    test('promotes <rte> to a track so the course renders', () {
      final data = GpxParser().parse(_routeOnlyGpx);

      expect(data.tracks, hasLength(1));
      final points = data.tracks.first.allPoints;
      expect(points, hasLength(3));
      expect(points.first.latLng.latitude, closeTo(49.47696879, 1e-8));
      expect(points.first.latLng.longitude, closeTo(18.04320007, 1e-8));
      expect(points.last.latLng.latitude, closeTo(49.47701550, 1e-8));
    });

    test('keeps the route name on the promoted track', () {
      final data = GpxParser().parse(_routeOnlyGpx);
      expect(data.tracks.first.name?.trim(), 'rte1');
    });

    // Regression: the stats panel adds route distance on top of track
    // distance, so a promoted route left in `routes` made the header
    // report a 109 km course as 218 km. Promotion must move, not copy.
    test('clears the promoted route so distance is not double counted', () {
      final data = GpxParser().parse(_routeOnlyGpx);

      expect(data.routes, isEmpty);
      expect(data.tracks.first.allPoints, hasLength(3));
    });

    test('route points parse with no elevation rather than failing', () {
      final data = GpxParser().parse(_routeOnlyGpx);
      final points = data.tracks.first.allPoints;
      expect(points.every((p) => p.elevation == null), isTrue);
    });

    test('does not duplicate the course when a real track exists', () {
      // A file carrying both should render the track only — the <rte>
      // there is usually a coarse plan, not a second course.
      final data = GpxParser().parse(_trackAndRouteGpx);

      expect(data.tracks, hasLength(1));
      expect(data.tracks.first.name, 'real track');
      expect(data.tracks.first.allPoints, hasLength(2));
      expect(data.routes, hasLength(1));
    });

    test('re-exports a promoted route without losing points', () {
      final parser = GpxParser();
      final reparsed = parser.parse(parser.export(parser.parse(_routeOnlyGpx)));

      expect(reparsed.tracks.first.allPoints, hasLength(3));
      // The exported file is track-based now, so a round trip must not
      // reintroduce a duplicate <rte> and re-inflate the distance.
      expect(reparsed.routes, isEmpty);
    });
  });
}
