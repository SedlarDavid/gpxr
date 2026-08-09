// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get activityBike => 'Bike';

  @override
  String get activityTrailRun => 'Trail run';

  @override
  String get appTitle => 'GPXR - GPX Route Editor';

  @override
  String get chartNoElevationData => 'No elevation data';

  @override
  String get climbAvgGradeTooltip => 'Average grade';

  @override
  String get climbCategoryBrutal => 'Brutal';

  @override
  String get climbCategoryCat1 => 'Cat 1';

  @override
  String get climbCategoryCat2 => 'Cat 2';

  @override
  String get climbCategoryCat3 => 'Cat 3';

  @override
  String get climbCategoryCat4 => 'Cat 4';

  @override
  String get climbCategoryEasy => 'Easy';

  @override
  String get climbCategoryHard => 'Hard';

  @override
  String get climbCategoryHc => 'HC';

  @override
  String get climbCategoryModerate => 'Moderate';

  @override
  String get climbCategoryVeryHard => 'Very hard';

  @override
  String climbDefaultName(int number) {
    return 'Climb $number';
  }

  @override
  String climbElevationRange(int start, int end) {
    return '$start → $end m';
  }

  @override
  String get climbEmptyHint =>
      'This track is relatively flat — climbs under 30 m gain or 300 m length are ignored.';

  @override
  String get climbEmptyTitle => 'No significant climbs';

  @override
  String climbMaxGrade(String grade) {
    return 'Max $grade%';
  }

  @override
  String get climbNoElevationHint =>
      'Import a GPX with elevation to see climb analysis.';

  @override
  String get climbNoElevationTitle => 'No elevation data';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonDescriptionLabel => 'Description';

  @override
  String get commonElevationGain => 'Elevation gain';

  @override
  String get commonElevationLoss => 'Elevation loss';

  @override
  String commonGainMeters(int value) {
    return '+$value m';
  }

  @override
  String get commonImport => 'Import';

  @override
  String get commonLengthTooltip => 'Length';

  @override
  String commonLossMeters(int value) {
    return '−$value m';
  }

  @override
  String get commonNameLabel => 'Name';

  @override
  String get commonRemove => 'Remove';

  @override
  String get commonSave => 'Save';

  @override
  String get commonSkip => 'Skip';

  @override
  String get descentAvgGradeTooltip => 'Average descent grade';

  @override
  String descentDefaultName(int number) {
    return 'Descent $number';
  }

  @override
  String get descentEmptyHint =>
      'This track is relatively flat — descents under 30 m loss or 300 m length are ignored.';

  @override
  String get descentEmptyTitle => 'No significant descents';

  @override
  String get descentKneeImpactTooltip => 'Estimated knee impact';

  @override
  String descentMaxGrade(String grade) {
    return 'Max −$grade%';
  }

  @override
  String get descentNoElevationHint =>
      'Import a GPX with elevation to see descent analysis.';

  @override
  String get descentSeverityTooltip => 'Descent severity';

  @override
  String get dialogAddWaypointTitle => 'Add Waypoint';

  @override
  String get dialogCreateNewButton => 'Create New';

  @override
  String get dialogEditWaypointTitle => 'Edit Waypoint';

  @override
  String get dialogFillElevationBody =>
      'This route has no elevation data, so there is no climb profile. GPXR can look up terrain height for each point from a public elevation service (Open-Meteo, Copernicus DEM 90m).';

  @override
  String get dialogFillElevationConfirm => 'Look up elevation';

  @override
  String get dialogFillElevationDecline => 'Not now';

  @override
  String get dialogFillElevationPrivacy =>
      'The route coordinates will be sent to that third-party service.';

  @override
  String get dialogFillElevationTitle => 'Add elevation data?';

  @override
  String get dialogImportTraceDeTrailBody =>
      'Trace de Trail\'s downloadable GPX doesn\'t include aid stations or checkpoints. Paste the race page URL to pull them in and snap them onto your track.';

  @override
  String get dialogImportTraceDeTrailTitle =>
      'Import waypoints from Trace de Trail';

  @override
  String get dialogImportWaypointsButton => 'Import waypoints';

  @override
  String get dialogNewRouteBody =>
      'Create a new empty route? Unsaved changes will be lost.';

  @override
  String get dialogNewRouteTitle => 'New Route';

  @override
  String get dialogRacePageUrlLabel => 'Race page URL';

  @override
  String dialogRemoveTrackBody(String name) {
    return 'Remove \"$name\" from this view? This does not affect the original GPX file on disk.';
  }

  @override
  String get dialogRemoveTrackTitle => 'Remove track?';

  @override
  String get dialogRenameTrackTitle => 'Rename track';

  @override
  String get dialogRouteNameHint => 'Enter route name';

  @override
  String get dialogRouteNameTitle => 'Route Name';

  @override
  String get dialogTraceDeTrailDetectedBody =>
      'This GPX was exported from Trace de Trail, which strips the waypoints (aid stations, medical points, checkpoints, time controls…) when you download it. We can fetch them straight from the race page and snap them onto your track.';

  @override
  String get dialogTraceDeTrailDetectedTitle => 'Trace de Trail detected';

  @override
  String get dialogTrackColorTitle => 'Track color';

  @override
  String get dialogTrackNameHint => 'Track name';

  @override
  String get drawerAddByKm => 'Add by km…';

  @override
  String get drawerAutoCreateFromClimbs => 'Auto-create from climbs';

  @override
  String get drawerExportFit => 'Export FIT (Garmin course)';

  @override
  String get drawerExportGpx => 'Export GPX';

  @override
  String get drawerExportTcx => 'Export TCX (legacy)';

  @override
  String get drawerImportFromTraceDeTrail => 'Import from Trace de Trail…';

  @override
  String get drawerImportGpx => 'Import GPX…';

  @override
  String get drawerLanguage => 'Language';

  @override
  String get drawerMergeGpx => 'Merge GPX…';

  @override
  String get drawerNewRoute => 'New route';

  @override
  String get drawerRequestFeature => 'Request a feature';

  @override
  String get drawerReverseDirection => 'Reverse direction';

  @override
  String get drawerSectionFile => 'File';

  @override
  String get drawerSectionRoute => 'Route';

  @override
  String get drawerSectionWaypoints => 'Waypoints';

  @override
  String elevationFilledPartial(int filled, int total) {
    return 'Added elevation to $filled of $total points — the rest hit the service limit, try again later';
  }

  @override
  String elevationFilledSummary(int count) {
    return 'Added elevation to $count points';
  }

  @override
  String errorElevationFailed(String error) {
    return 'Elevation lookup failed: $error';
  }

  @override
  String errorExportFailed(String error) {
    return 'Failed to export: $error';
  }

  @override
  String errorExportFitFailed(String error) {
    return 'Failed to export FIT: $error';
  }

  @override
  String errorExportTcxFailed(String error) {
    return 'Failed to export TCX: $error';
  }

  @override
  String errorImportFailed(String error) {
    return 'Failed to import file: $error';
  }

  @override
  String get errorInvalidDistanceKm => 'Enter a valid distance in km';

  @override
  String errorMergeFailed(String error) {
    return 'Failed to merge file: $error';
  }

  @override
  String get exportFitSuccess =>
      'FIT course exported — upload to Garmin Connect → Training → Courses → Import';

  @override
  String get exportGpxSuccess => 'GPX file exported successfully';

  @override
  String get exportTcxSuccess =>
      'TCX file exported — upload to Garmin Connect as course';

  @override
  String importErrorFailed(String message) {
    return 'Import failed: $message';
  }

  @override
  String importMergedSummary(int trackCount, int fileCount) {
    String _temp0 = intl.Intl.pluralLogic(
      fileCount,
      locale: localeName,
      other: '$fileCount files',
      one: '$fileCount file',
    );
    String _temp1 = intl.Intl.pluralLogic(
      fileCount,
      locale: localeName,
      other: '$fileCount files',
      one: '$fileCount file',
    );
    String _temp2 = intl.Intl.pluralLogic(
      trackCount,
      locale: localeName,
      other: 'Merged $trackCount tracks from $_temp0',
      one: 'Merged $trackCount track from $_temp1',
    );
    return '$_temp2';
  }

  @override
  String get importNoWaypointsFound => 'No waypoints found on that page';

  @override
  String importWaypointsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imported $count waypoints',
      one: 'Imported $count waypoint',
    );
    return '$_temp0';
  }

  @override
  String get languageCzech => 'Čeština';

  @override
  String get languageEnglish => 'English';

  @override
  String loadingFetchingElevation(int done, int total) {
    return 'Looking up elevation… $done of $total points';
  }

  @override
  String get loadingFetchingTraceDeTrail =>
      'Fetching waypoints from Trace de Trail…';

  @override
  String get loadingGeneric => 'Loading…';

  @override
  String loadingMergingFile(String fileName) {
    return 'Merging $fileName…';
  }

  @override
  String loadingMergingFileOfTotal(int current, int total, String fileName) {
    return 'Merging $current of $total: $fileName…';
  }

  @override
  String get loadingOpeningFile => 'Opening file…';

  @override
  String loadingParsingFile(String fileName) {
    return 'Parsing $fileName…';
  }

  @override
  String loadingParsingFileOfTotal(int current, int total, String fileName) {
    return 'Parsing $current of $total: $fileName…';
  }

  @override
  String get loadingReadingFile => 'Reading file…';

  @override
  String get mapAddByKm => 'by km';

  @override
  String get mapFinishTooltip => 'Finish';

  @override
  String get mapFitToRoute => 'Fit to route';

  @override
  String get mapHoverNoElevation => 'No elevation';

  @override
  String get mapLayerOutdoor => 'Outdoor (Mapy.com)';

  @override
  String get mapLayerOutdoorNoKey => 'Outdoor (Mapy.com) — API key missing';

  @override
  String get mapLayerTopographic => 'Topographic (OpenTopoMap)';

  @override
  String get mapModeAddPoint => 'Click map to add track point';

  @override
  String get mapModeAddWaypoint => 'Click map to add waypoint';

  @override
  String get mapModeDeletePoint => 'Click a point to delete it';

  @override
  String get mapModeView => 'View mode';

  @override
  String get mapRouteColor => 'Route color';

  @override
  String get mapStartTooltip => 'Start';

  @override
  String get mapStyleTooltip => 'Map style';

  @override
  String get mapZoomIn => 'Zoom in';

  @override
  String get mapZoomOut => 'Zoom out';

  @override
  String get profileHoverHint => 'Hover or drag the chart to inspect';

  @override
  String get profileNoTrackLoaded => 'No route loaded';

  @override
  String get profileNoTrackPoints => 'No track points';

  @override
  String get profileOpenDetailTooltip => 'Open profile detail';

  @override
  String get profileTitle => 'Elevation profile';

  @override
  String splitCutoff(String time) {
    return 'cutoff $time';
  }

  @override
  String get splitHeaderKm => 'KM';

  @override
  String get splitHeaderToNext => 'TO NEXT';

  @override
  String get splitHeaderWaypoint => 'WAYPOINT';

  @override
  String get splitNoDataHint =>
      'Load a GPX with waypoints to see a splits table.';

  @override
  String get splitNoTrackHint =>
      'Splits need a track to project waypoints onto.';

  @override
  String get splitNoTrackTitle => 'No track';

  @override
  String get splitNoWaypointsHint =>
      'Add waypoints on the map or import them from Trace de Trail (Tools menu).';

  @override
  String get splitNoWaypointsTitle => 'No waypoints';

  @override
  String get statWaypointsTooltip => 'Waypoints';

  @override
  String get tabClimbs => 'Climbs';

  @override
  String get tabDescents => 'Descents';

  @override
  String get tabPoints => 'Points';

  @override
  String get tabSplits => 'Splits';

  @override
  String get tabTracks => 'Tracks';

  @override
  String get tabWaypoints => 'Waypoints';

  @override
  String get toolbarActivityTooltip =>
      'Activity type — drives climb grading and grade colors. Trail running uses steeper thresholds than cycling.';

  @override
  String get toolbarCheckTrackPts => 'Track pts';

  @override
  String get toolbarCheckWaypoints => 'Waypoints';

  @override
  String get toolbarMenuTooltip => 'Menu';

  @override
  String get toolbarModeAddPoint => 'Add Point';

  @override
  String get toolbarModeAddWaypoint => 'Add Waypoint';

  @override
  String get toolbarModeDelete => 'Delete';

  @override
  String get toolbarModeView => 'View';

  @override
  String get toolbarSwitchToDarkMode => 'Switch to dark mode';

  @override
  String get toolbarSwitchToLightMode => 'Switch to light mode';

  @override
  String toolbarTooltipHide(String item) {
    return 'Hide $item';
  }

  @override
  String toolbarTooltipShow(String item) {
    return 'Show $item';
  }

  @override
  String get trackChangeColorTooltip => 'Change color';

  @override
  String trackDefaultName(int number) {
    return 'Track $number';
  }

  @override
  String get trackDistanceTooltip => 'Distance';

  @override
  String get trackEditNameTooltip => 'Edit name';

  @override
  String get trackEmptyHint =>
      'Use Import GPX or Merge GPX from the menu to add tracks.';

  @override
  String get trackEmptyTitle => 'No tracks loaded';

  @override
  String get trackHideDetails => 'Hide details';

  @override
  String get trackHideTooltip => 'Hide track';

  @override
  String get trackNoPointsHint =>
      'Use the add point tool to place points on the map';

  @override
  String get trackNoPointsTitle => 'No track points yet';

  @override
  String trackPointElevation(int elevation) {
    return 'Ele: ${elevation}m';
  }

  @override
  String get trackPointRemoveTooltip => 'Remove point';

  @override
  String trackPointsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pts',
      one: '$count pt',
    );
    return '$_temp0';
  }

  @override
  String get trackPointsTooltip => 'Track points';

  @override
  String get trackRemoveTooltip => 'Remove track';

  @override
  String get trackRenameTooltip => 'Rename track';

  @override
  String get trackRouteDetails => 'Route details';

  @override
  String trackSegmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segments',
      one: '$count segment',
    );
    return '$_temp0';
  }

  @override
  String get trackShowTooltip => 'Show track';

  @override
  String get trackTotalDistanceTooltip => 'Total distance';

  @override
  String get trackUntitledRoute => 'Untitled Route';

  @override
  String get welcomeDontShowAgain => 'Don\'t show this again';

  @override
  String get welcomeFeatureEditTracks =>
      'Edit tracks and waypoints directly on the map.';

  @override
  String get welcomeFeatureElevationProfile =>
      'Interactive elevation profile with climb detection and cycling-style category badges.';

  @override
  String get welcomeFeatureGarminExport =>
      'Garmin course-point compatible GPX export.';

  @override
  String get welcomeFeatureTraceDeTrailImport =>
      'One-click Trace de Trail waypoint import (Tools → Import waypoints from Trace de Trail).';

  @override
  String get welcomeGetStarted => 'Get started';

  @override
  String get welcomeImportHint =>
      'Import a GPX file or create a new route to get started';

  @override
  String get welcomeIntro =>
      'A lightweight GPX route editor for trail runners and hikers. Plan, tweak and annotate tracks straight in your browser — no install required.';

  @override
  String get welcomeNoRouteLoaded => 'No route loaded';

  @override
  String get welcomeSupportText =>
      'GPXR is free and open source. If it helped you, a coffee keeps it maintained.';

  @override
  String get welcomeTitle => 'Welcome to GPXR';

  @override
  String get wptAddByKmButton => 'Add by km';

  @override
  String get wptAddByKmNoTrack =>
      'Load a track first so we know where the km-marks are';

  @override
  String get wptAddByKmTitle => 'Add waypoint by km';

  @override
  String wptAddByKmTrackLength(String km) {
    return 'Track length: $km km';
  }

  @override
  String wptAddedSummitWaypoints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Added $count summit waypoints',
      one: 'Added $count summit waypoint',
    );
    return '$_temp0';
  }

  @override
  String wptAtDistance(String distance) {
    return '@ $distance';
  }

  @override
  String wptCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wpts',
      one: '$count wpt',
    );
    return '$_temp0';
  }

  @override
  String get wptCutoffHelper => 'Race cutoff time at this waypoint';

  @override
  String get wptCutoffHint => '12:30 or 4:15:00';

  @override
  String get wptCutoffLabel => 'Cutoff (optional)';

  @override
  String wptDefaultName(String typeLabel, int number) {
    return '$typeLabel $number';
  }

  @override
  String get wptDefaultNameAidStation => 'Aid station';

  @override
  String get wptDefaultNameGeneric => 'Waypoint';

  @override
  String wptDistanceHelper(String length) {
    return 'Track length: $length km — change to slide along route';
  }

  @override
  String get wptDistanceHint => 'e.g. 12.5';

  @override
  String get wptDistanceLabel => 'Distance (km)';

  @override
  String get wptEditTooltip => 'Edit Waypoint';

  @override
  String get wptEmptyHint =>
      'Add stops like aid stations, summits, or water sources';

  @override
  String get wptEmptyTitle => 'No waypoints yet';

  @override
  String get wptNameHint => 'e.g. Aid Station 1';

  @override
  String get wptNameOptionalLabel => 'Name (optional)';

  @override
  String get wptNoNewClimbsFound => 'No new climbs found to mark';

  @override
  String wptOffTrackMeters(int meters) {
    return '${meters}m off';
  }

  @override
  String get wptRemoveTooltip => 'Remove waypoint';

  @override
  String get wptSnapTooltip => 'Snap to track';

  @override
  String get wptTypeAidStation => 'Aid Station';

  @override
  String get wptTypeCamp => 'Camp';

  @override
  String get wptTypeDanger => 'Danger';

  @override
  String get wptTypeFinish => 'Finish';

  @override
  String get wptTypeFood => 'Food';

  @override
  String get wptTypeGeneric => 'Generic';

  @override
  String get wptTypeInfo => 'Info';

  @override
  String get wptTypeLabel => 'Type';

  @override
  String get wptTypeMedical => 'Medical';

  @override
  String get wptTypeParking => 'Parking';

  @override
  String get wptTypeStart => 'Start';

  @override
  String get wptTypeSummit => 'Summit';

  @override
  String get wptTypeWater => 'Water';

  @override
  String get wptUnnamed => 'Unnamed';

  @override
  String get wptAddByPlaceButton => 'Search place';

  @override
  String get wptAddByPlaceTitle => 'Add waypoint by place';

  @override
  String get wptAddByPlaceHelp =>
      'Search a place or POI by name. Results are ranked near the current map view — pan the map to search elsewhere.';

  @override
  String get wptAddByPlaceNoKey => 'Place search needs a Mapy.com API key';

  @override
  String get wptPlaceQueryLabel => 'Place name';

  @override
  String get wptPlaceQueryHint => 'e.g. Studánka, rozhledna, parking';

  @override
  String get wptPlaceNoResults => 'No places found — try a different name';

  @override
  String wptPlaceSnapped(String km) {
    return 'On route at $km km — snapped to the track';
  }

  @override
  String wptPlaceOffTrack(String meters, String km) {
    return '$meters m off the route (nearest point at $km km). The waypoint keeps the real position of the place.';
  }

  @override
  String get drawerAddByPlace => 'Add by place…';

  @override
  String get mapAddByPlace => 'by place';
}
