// End-to-end of the fix: a route-only GPX with no elevation is parsed,
// promoted to a renderable track, detected as needing elevation, and
// backfilled from the (stubbed) terrain service — after which the
// profile chart and climb detection have real data to work with.
//
// Browser-only: GpxProvider reads localStorage through `package:web`,
// so it needs `dart:js_interop` and cannot run on the VM. Run with
// `--platform chrome` (which is the app's only real target anyway).
@Tags(['browser', 'skip_very_good_optimization'])
library;

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:gpxr/providers/gpx_provider.dart';
import 'package:gpxr/services/elevation_service.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

/// Mirrors the structure of the real OCAD/SHOCart race export: GPX 1.1,
/// a single `<rte>`, no `<ele>`, no `<trk>`.
const _raceExport = '''
<?xml version="1.0" encoding="UTF-8" standalone="no" ?>
<gpx xmlns="http://www.topografix.com/GPX/1/1"
creator="OCAD Verze 11.5.9" version="1.1">
  <metadata><name>Race course</name></metadata>
  <rte>
    <name> rte1 </name>
    <rtept lat="49.4770" lon="18.0432"></rtept>
    <rtept lat="49.4780" lon="18.0442"></rtept>
    <rtept lat="49.4790" lon="18.0452"></rtept>
    <rtept lat="49.4800" lon="18.0462"></rtept>
  </rte>
</gpx>
''';

void main() {
  test('route-only race export becomes a profileable course', () async {
    final provider = GpxProvider();
    provider.loadFromString(_raceExport, 'h108.gpx');

    // 1. The course renders: points landed on a track, not just routes.
    expect(provider.data!.tracks, hasLength(1));
    expect(provider.data!.tracks.first.allPoints, hasLength(4));

    // 2. Distance is real, but there is no profile to draw yet.
    final before = provider.elevationProfile();
    expect(before.isEmpty, isFalse);
    expect(before.totalDistance, greaterThan(0));
    expect(before.hasElevation, isFalse);
    expect(provider.needsElevation, isTrue);

    // 3. Backfill from a stubbed DEM — a climb from 300m to 360m.
    var next = 300.0;
    final service = ElevationService(
      client: MockClient((request) async {
        final lats = request.url.queryParameters['latitude'] ?? '';
        final count = lats.isEmpty ? 0 : lats.split(',').length;
        final results = List.generate(count, (_) {
          final v = next;
          next += 20;
          return v;
        });
        return http.Response(jsonEncode({'elevation': results}), 200);
      }),
    );

    final result = await provider.fillElevationFromTerrain(service: service);
    expect(result.filled, 4);
    expect(result.requested, 4);

    // 4. The profile now has usable elevation, and the offer goes away.
    final after = provider.elevationProfile();
    expect(after.hasElevation, isTrue);
    expect(after.minElevation, 300.0);
    expect(after.maxElevation, 360.0);
    expect(provider.needsElevation, isFalse);

    // 5. Distance is untouched by the elevation fill.
    expect(after.totalDistance, closeTo(before.totalDistance, 0.001));
  });
}
