# Changelog

All notable changes to GPXR are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and this
project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.9.0] — 2026-08-09

### Added
- **Add waypoint by place search**: a third way to place a waypoint,
  alongside clicking the map and entering a km. Type a place or POI name
  ("studánka", "rozhledna", "parkoviště"), pick it from Mapy.com's
  suggestions, and the waypoint lands on that place's surveyed
  coordinates. This is the accurate option when a race brief's distances
  cannot be trusted: adding by km follows the organizer's figure, which
  drifts by hundreds of metres whenever the published route was traced
  sloppily, while a searched POI is exact and GPXR derives the km from
  the track instead.
  - Results are biased toward the current map viewport, so panning the
    map re-targets the search — the same word returns springs in the
    Šumava or in Prague depending on where you are looking.
  - Each suggestion shows its distance along the course, or how far off
    the route it lies. Places within the 120 m snap tolerance are pulled
    onto the track and carry a track distance (so they still export as
    Garmin course points); places beyond it keep their real coordinates
    and are flagged with an explicit off-route warning, rather than
    being dragged onto a spot that does not exist.
  - Reachable from the drawer menu (Add by place), the map's
    waypoint-mode badge, and the empty waypoints state.
  - Uses the existing `MAPY_API_KEY` — no new credential. The entry
    points are hidden when no key is configured.

## [1.8.1] — 2026-08-02

### Added
- **Route-only GPX import**: GPX files containing only `<rte>` /
  `<rtept>` and no `<trk>` — how OCAD / SHOCart map exports and many
  race organizers ship a course — now render. The parser promotes such
  routes to tracks, so the map, elevation profile, climb/descent
  detection and FIT/TCX export all work on them. Previously the file
  parsed without error and the app showed nothing at all.
- **Terrain elevation backfill**: when an imported course has no `<ele>`
  data anywhere, GPXR offers to look up each point's terrain height from
  Open-Meteo (Copernicus DEM 90 m, no API key). The dialog states that
  the coordinates go to a third-party service before any request is
  made. Progress is reported per batch; if the service's hourly quota
  runs out partway, the elevations already resolved are kept and the
  snackbar reports how many of the requested points were filled.

### Fixed
- **Doubled distance on route-only files**: the stats panel adds route
  distance on top of track distance, so a promoted route left in both
  collections reported a 109 km course as 218 km. Promotion now moves
  the points instead of copying them.

### Changed
- `dart_test.yaml`: browser-only suites (anything booting widgets or
  `GpxProvider`, which reach `package:web`) are tagged `browser` and
  excluded from VM runs, with `skip_very_good_optimization` so the
  test optimizer stops pulling them into the shared VM entry point.
  Run them with `very_good test --platform chrome --tags browser`.

## [1.8.0+13] — 2026-07-18 — SEO remediation

### Added
- **Social share image**: `web/og-image.png` (1200×630) — the OG /
  Twitter card image referenced by the meta tags was missing (404), so
  every shared link rendered a blank card. Now a branded card.
- **`llms.txt`**: a root-level summary for AI crawlers (ChatGPT,
  Perplexity, Claude) describing what GPXR is and does.
- **Czech SEO surface at `/cs/`**: a prerendered Czech twin of the home
  page with Czech `<title>`, meta, JSON-LD and crawlable prose. English
  and Czech now cross-reference via `hreflang` (`en` / `cs` /
  `x-default`), and the sitemap lists both URLs. The Czech page boots the
  same app in Czech via the persisted-locale key.
- **`web/staticwebapp.config.json`**: sets `Cache-Control` on Azure
  Static Web Apps (revalidating cache for the stable-named Flutter JS /
  wasm, long-immutable for the pinned CanvasKit, short cache for the
  service worker and HTML) and maps the `.wasm` MIME type.

### Changed
- **JSON-LD enriched**: added `author` (with GitHub `sameAs`),
  `screenshot`, `softwareVersion`, and a `SoftwareApplication` type.
- **Meta description trimmed** to ≤160 chars (kept the load-bearing
  keywords) so it no longer truncates in search results.
- Added a crawlable link to the GitHub repo in the SEO prose.
- README: documented the Azure config file and corrected the
  Flutter-web caching guidance (stable filenames → revalidate, not
  `immutable`).

## [1.8.0] — 2026-06-12

### Added
- **Czech localization with in-app language switcher**: the full UI
  (219 strings, including proper Czech ICU plural forms) is now
  available in Czech. Switch languages from the drawer's language
  tile; the choice persists in `localStorage` across sessions.
  English stays the default. Contributed by Tomáš Sláma
  ([@slamatomas](https://github.com/slamatomas)) in
  [#1](https://github.com/SedlarDavid/gpxr/pull/1) — the project's
  first external contribution.
- `CONTRIBUTORS.md` — see it for everyone who has helped.
- Test coverage for the new locale machinery: `AppLocale`
  init/toggle/persistence unit tests (via a new `LocalStore` seam
  with an in-memory VM implementation), enum→label mapping tests for
  all 33 localized enum cases in both languages, and an ARB parity
  guard that fails CI when a key is missing a translation.

### Changed
- Enum display names are routed through `localizedLabel(l10n)`
  extensions; the English `label` fields remain the data-layer
  source for GPX `<sym>`/`<type>` round-tripping, which is matched
  on import — waypoint and track *names* are freeform and may be
  localized.
- Default names for new waypoints ("Občerstvovací stanice 3") and
  unnamed tracks ("Trasa 2") follow the active language.

## [1.7.0] — 2026-05-16

### Added
- **Export FIT (Garmin course)**: drawer menu → Export FIT writes a
  binary Garmin Training Center FIT course file. Unlike TCX (which
  Garmin Connect strips of imported `<CoursePoint>` blocks on the
  Courses → Import path), FIT round-trips every `course_point`
  message intact, so all aid stations land on the watch with their
  correct names, types, and km marks. Built as a pure-Dart encoder
  (no `fit_tool` dependency) so it compiles to web. Watch alerts
  fire by timestamp/distance, which is independent of Garmin
  Connect's lat/lon projection — meaning out-and-back / lollipop
  routes get correct alerts at every pass through a repeated
  location.

### Changed
- TCX exporter now adheres strictly to the Garmin TCX v2 schema —
  `CoursePointName_t` capped at 10 chars with ASCII fold + de-dup
  counter, `<Time>` and `<Position>` snapped to an exact
  `<Trackpoint>` (Garmin Connect drops course points whose Time
  doesn't match a real Trackpoint), and `Course/Name` truncated to
  15 chars with ASCII fold. The plain `.gpx` export is unchanged.
- Internal: new `ElevationProfile.nearestIndexForDistance` helper
  exposes the bsearch-driven snap-to-nearest-point operation that
  both the TCX and FIT exporters now use.

## [1.6.1] — 2026-05-16

### Fixed
- **Re-import of GPXR-exported GPX dropped stored track distances**:
  `findAllElements('trackDistance')` without an explicit namespace
  only matched the unqualified local name, so our own exports —
  which emit `<gpxr:trackDistance>` (and `<gpxr:cutoff>`) — were
  parsed back without those extensions. Out-and-back routes then
  fell through to projection-based km display and aid stations
  shifted onto the wrong pass again. Parser now matches with
  `namespace: '*'` so both prefixed and unprefixed forms round-trip.

## [1.6.0] — 2026-05-16

### Added
- **Export TCX (Garmin)**: drawer menu → Export TCX writes a Garmin
  Training Center Database v2 `<Course>` document with each waypoint
  emitted as an ordered `<CoursePoint>` block. Garmin Connect places
  course points by `<Time>` rather than projecting lat/lon onto the
  nearest segment, so on out-and-back / lollipop routes every aid
  station now lands at the correct km when the course is uploaded to a
  Garmin watch. Times are synthesized from a constant trail-running
  pace (≈ 8 km/h) — Garmin only requires monotonic ordering, not
  realistic timing. The plain `.gpx` export is unchanged for tools
  like mapy.com that don't speak TCX.

## [1.5.1] — 2026-05-16

### Fixed
- **Waypoint km on out-and-back / lollipop routes**: waypoints added
  by km (or auto-generated, snapped, or scraped) now persist their
  along-track distance instead of being re-projected from lat/lon on
  every render. On routes that pass the same point twice (an
  out-and-back course's aid station, a lollipop's neck), projection
  would pick whichever pass was geometrically closest — often the
  wrong one. The stored distance round-trips through GPX as
  `<extensions><gpxr:trackDistance>` and is invalidated whenever the
  waypoint is moved to a free lat/lon.

## [1.5.0] — 2026-05-01

### Added
- **Edit waypoint by km**: the edit dialog now exposes the waypoint's
  projected distance along the track. Type a new value to slide the
  waypoint along the route — handy when a race brief moves an aid
  station by a few hundred metres after the GPX was already annotated.
- Single-track GPX files that put their name only in `<metadata>` now
  mirror that name onto the track itself, so the sidebar and re-export
  carry the route name instead of "Track 1".

### Fixed
- GPX exports always end in `.gpx`, even when the source file was
  imported as `*.xml`. Avoids round-tripping `route.xml → route.xml`,
  which left users wondering why the download wasn't a real GPX.
- Dark-mode contrast on the type-chip row in the Edit Waypoint dialog
  — the unselected chips' labels were inheriting Material's default
  dim colour and looked unreadable on the dark surface.
- Dark-mode contrast on the elevation-profile detail view's app bar —
  the title used to render as light-on-light because the bar was
  hard-coded to `Colors.white`.

## [1.4.0] — 2026-04-22

### Added
- **Tracks tab**: per-track row with distance, gain/loss, point count,
  visibility toggle, color picker, rename and delete. Hidden tracks
  drop out of the global stats, climbs, descents and elevation
  profile, so the aggregated picture only reflects what's visible.
- **Multi-file merge**: append additional GPX files into the current
  session without losing what's already loaded. Each merged track
  gets its own colour from the palette so they're easy to tell apart.
- **Dark mode**: slate-tinted dark palette (default) plus a sun/moon
  toggle in the toolbar. Persisted in localStorage.

### Performance
- Cached profile / climbs / descents / waypoint projections — the
  combined profile across visible tracks is built once per mutation
  and reused, so hover and tab-switch on a 45 k-point track stay at
  60 fps. Cosmetic state (selection, edit mode) doesn't invalidate
  the cache.

## [1.3.0] — 2026-04-12

### Added
- **Descents tab**: symmetric counterpart to climbs — every
  significant downhill is detected with length, loss, average grade,
  max grade and a difficulty badge. In trail-running mode the badge
  estimates **knee impact** (eccentric quad load), tuned slightly
  tighter than the climb ladder because long descents are often the
  limiting factor in ultras. Hovering a descent paints it orange on
  the map and on the elevation chart.

## [1.2.0] — 2026-04-05

### Added
- **Profile detail view**: tap the expand icon on the small chart to
  open a full-screen detail with a tall interactive profile, hover
  read-out of distance + elevation, and Climbs / Descents / Splits /
  Waypoints tabs side by side — for inspecting each section of the
  route without the map competing for attention.

## [1.1.0] — 2026-03-20

### Added
- **Add by km**: enter a distance from the race brief instead of
  hunting for the spot on the map (drawer menu → Add by km, or the
  "Add by km" button on the empty waypoints state).
- **Route colour picker**: 10-swatch palette (Strava red default) so
  the track stays readable on busy basemaps. Persisted in
  localStorage.
- Responsive layout polish for phones — draggable bottom panel
  instead of side-by-side editor.
- "Request feature" link in the toolbar drawer that opens a pre-filled
  GitHub issue.

## [1.0.0] — 2026-02-28

Initial public release.

### Highlights
- GPX import / export, multi-tile basemap, point edit / move / insert
  / reverse.
- Rich waypoint types (aid station, medical, water, food, summit,
  camp, parking, info, danger, start, finish, generic) with snap-to-
  track on click or drop. Garmin course-point compatible on export.
- Cutoff times round-tripped through GPX `<extensions>` so other
  tools just ignore them.
- Auto-create summit waypoints from detected climbs.
- Trace de Trail importer: paste a race URL or auto-detect it from
  imported GPX metadata to pull every waypoint the downloadable GPX
  strips out (aid stations, medical points, time checkpoints, …).
- Interactive elevation profile with hover crosshair synchronised to
  the map, hysteresis-filtered ascent / descent, climb detection with
  difficulty badges, splits table.
- Activity profile (Trail run / Bike) drives climb / descent
  thresholds and grade-colour ramps.

[1.6.2]: https://github.com/SedlarDavid/gpxr/compare/v1.6.1...v1.6.2
[1.7.0]: https://github.com/SedlarDavid/gpxr/compare/v1.6.1...v1.7.0
[1.6.1]: https://github.com/SedlarDavid/gpxr/compare/v1.6.0...v1.6.1
[1.6.0]: https://github.com/SedlarDavid/gpxr/compare/v1.5.1...v1.6.0
[1.5.1]: https://github.com/SedlarDavid/gpxr/compare/v1.5.0...v1.5.1
[1.5.0]: https://github.com/SedlarDavid/gpxr/compare/v1.4.0...v1.5.0
[1.4.0]: https://github.com/SedlarDavid/gpxr/compare/v1.3.0...v1.4.0
[1.3.0]: https://github.com/SedlarDavid/gpxr/compare/v1.2.0...v1.3.0
[1.2.0]: https://github.com/SedlarDavid/gpxr/compare/v1.1.0...v1.2.0
[1.1.0]: https://github.com/SedlarDavid/gpxr/compare/v1.0.0...v1.1.0
[1.0.0]: https://github.com/SedlarDavid/gpxr/releases/tag/v1.0.0
