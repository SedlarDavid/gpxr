import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_cs.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('cs'),
    Locale('en'),
  ];

  /// ActivityType.label rendered in the activity popup menu items and the collapsed toolbar button. Literal is DEFINED in gpx
  ///
  /// In en, this message translates to:
  /// **'Bike'**
  String get activityBike;

  /// ActivityType.label rendered in the activity popup menu items and the collapsed toolbar button. Literal is DEFINED in gpx
  ///
  /// In en, this message translates to:
  /// **'Trail run'**
  String get activityTrailRun;

  /// browser tab title
  ///
  /// In en, this message translates to:
  /// **'GPXR - GPX Route Editor'**
  String get appTitle;

  /// elevation profile chart empty-state when the track has points but no elevation values
  ///
  /// In en, this message translates to:
  /// **'No elevation data'**
  String get chartNoElevationData;

  /// tooltip on average grade stat in climb tile
  ///
  /// In en, this message translates to:
  /// **'Average grade'**
  String get climbAvgGradeTooltip;

  /// ClimbCategory.label; hardest trail-running climb difficulty badge (trail run activity)
  ///
  /// In en, this message translates to:
  /// **'Brutal'**
  String get climbCategoryBrutal;

  /// ClimbCategory.label; cycling climb category badge in sidebar climbs list / profile chips (bike activity)
  ///
  /// In en, this message translates to:
  /// **'Cat 1'**
  String get climbCategoryCat1;

  /// ClimbCategory.label; cycling climb category badge in sidebar climbs list / profile chips (bike activity)
  ///
  /// In en, this message translates to:
  /// **'Cat 2'**
  String get climbCategoryCat2;

  /// ClimbCategory.label; cycling climb category badge in sidebar climbs list / profile chips (bike activity)
  ///
  /// In en, this message translates to:
  /// **'Cat 3'**
  String get climbCategoryCat3;

  /// ClimbCategory.label enum display label; cycling climb category badge shown in the sidebar climbs list (sidebar.dart:1694
  ///
  /// In en, this message translates to:
  /// **'Cat 4'**
  String get climbCategoryCat4;

  /// ClimbCategory.label; trail-running climb difficulty badge in sidebar climbs list / profile chips (trail run activity). C
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get climbCategoryEasy;

  /// ClimbCategory.label; trail-running climb difficulty badge (trail run activity). Neuter form for "stoupání"
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get climbCategoryHard;

  /// ClimbCategory.label; hardest cycling category badge (hors categorie). Standard cycling jargon — stays "HC" in Czech per
  ///
  /// In en, this message translates to:
  /// **'HC'**
  String get climbCategoryHc;

  /// ClimbCategory.label; trail-running climb difficulty badge (trail run activity)
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get climbCategoryModerate;

  /// ClimbCategory.label; trail-running climb difficulty badge (trail run activity). Neuter form for "stoupání"
  ///
  /// In en, this message translates to:
  /// **'Very hard'**
  String get climbCategoryVeryHard;

  /// generated climb title in climb tile
  ///
  /// In en, this message translates to:
  /// **'Climb {number}'**
  String climbDefaultName(int number);

  /// climb/descent tile footer: start→end elevation with meters unit
  ///
  /// In en, this message translates to:
  /// **'{start} → {end} m'**
  String climbElevationRange(int start, int end);

  /// Climbs tab empty-state subtitle explaining detection thresholds
  ///
  /// In en, this message translates to:
  /// **'This track is relatively flat — climbs under 30 m gain or 300 m length are ignored.'**
  String get climbEmptyHint;

  /// Climbs tab empty-state title when no climbs detected
  ///
  /// In en, this message translates to:
  /// **'No significant climbs'**
  String get climbEmptyTitle;

  /// climb tile footer: max grade; number pre-formatted with toStringAsFixed(1)
  ///
  /// In en, this message translates to:
  /// **'Max {grade}%'**
  String climbMaxGrade(String grade);

  /// Climbs tab empty-state subtitle
  ///
  /// In en, this message translates to:
  /// **'Import a GPX with elevation to see climb analysis.'**
  String get climbNoElevationHint;

  /// Climbs tab empty-state title when profile has no elevation
  ///
  /// In en, this message translates to:
  /// **'No elevation data'**
  String get climbNoElevationTitle;

  /// Confirm FilledButton in the Add Waypoint dialog (shared verb)
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonAdd;

  /// dialog cancel button (route name, track color, rename track, remove track, edit waypoint)
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// TextField labelText in edit waypoint dialog
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get commonDescriptionLabel;

  /// tooltip on gain stat chips (route stats, track tile, climb tile)
  ///
  /// In en, this message translates to:
  /// **'Elevation gain'**
  String get commonElevationGain;

  /// tooltip on loss stat chips (route stats, track tile, descent tile)
  ///
  /// In en, this message translates to:
  /// **'Elevation loss'**
  String get commonElevationLoss;

  /// stat chip label: elevation gain with plus sign and meters unit (track tile, climb tile)
  ///
  /// In en, this message translates to:
  /// **'+{value} m'**
  String commonGainMeters(int value);

  /// FilledButton confirming the Trace de Trail URL dialog
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get commonImport;

  /// tooltip on length stat in climb tile and descent tile
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get commonLengthTooltip;

  /// stat chip label: elevation loss with U+2212 minus and meters unit (track tile, descent tile)
  ///
  /// In en, this message translates to:
  /// **'−{value} m'**
  String commonLossMeters(int value);

  /// TextField labelText in edit waypoint dialog
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get commonNameLabel;

  /// destructive confirm button in remove-track dialog
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get commonRemove;

  /// dialog confirm button (route name, rename track, edit waypoint)
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// TextButton declining the Trace de Trail enrichment dialog
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get commonSkip;

  /// tooltip on average grade stat in descent tile
  ///
  /// In en, this message translates to:
  /// **'Average descent grade'**
  String get descentAvgGradeTooltip;

  /// generated descent title in descent tile
  ///
  /// In en, this message translates to:
  /// **'Descent {number}'**
  String descentDefaultName(int number);

  /// Descents tab empty-state subtitle explaining detection thresholds
  ///
  /// In en, this message translates to:
  /// **'This track is relatively flat — descents under 30 m loss or 300 m length are ignored.'**
  String get descentEmptyHint;

  /// Descents tab empty-state title when no descents detected
  ///
  /// In en, this message translates to:
  /// **'No significant descents'**
  String get descentEmptyTitle;

  /// tooltip on descent category badge when activity is trail run (ternary)
  ///
  /// In en, this message translates to:
  /// **'Estimated knee impact'**
  String get descentKneeImpactTooltip;

  /// descent tile footer: max grade with U+2212 minus; number pre-formatted with toStringAsFixed(1)
  ///
  /// In en, this message translates to:
  /// **'Max −{grade}%'**
  String descentMaxGrade(String grade);

  /// Descents tab empty-state subtitle
  ///
  /// In en, this message translates to:
  /// **'Import a GPX with elevation to see descent analysis.'**
  String get descentNoElevationHint;

  /// tooltip on descent category badge when activity is bike (ternary)
  ///
  /// In en, this message translates to:
  /// **'Descent severity'**
  String get descentSeverityTooltip;

  /// AlertDialog title shown when clicking the map in add-waypoint mode
  ///
  /// In en, this message translates to:
  /// **'Add Waypoint'**
  String get dialogAddWaypointTitle;

  /// FilledButton confirming the New Route dialog
  ///
  /// In en, this message translates to:
  /// **'Create New'**
  String get dialogCreateNewButton;

  /// dialog title: edit waypoint
  ///
  /// In en, this message translates to:
  /// **'Edit Waypoint'**
  String get dialogEditWaypointTitle;

  /// AlertDialog body explaining the elevation backfill offer
  ///
  /// In en, this message translates to:
  /// **'This route has no elevation data, so there is no climb profile. GPXR can look up terrain height for each point from a public elevation service (Open-Meteo, Copernicus DEM 90m).'**
  String get dialogFillElevationBody;

  /// FilledButton accepting the elevation backfill dialog
  ///
  /// In en, this message translates to:
  /// **'Look up elevation'**
  String get dialogFillElevationConfirm;

  /// TextButton declining the elevation backfill dialog
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get dialogFillElevationDecline;

  /// Privacy note shown in the elevation backfill dialog
  ///
  /// In en, this message translates to:
  /// **'The route coordinates will be sent to that third-party service.'**
  String get dialogFillElevationPrivacy;

  /// AlertDialog title offering to backfill missing elevation from a terrain model
  ///
  /// In en, this message translates to:
  /// **'Add elevation data?'**
  String get dialogFillElevationTitle;

  /// AlertDialog body of the manual Trace de Trail import dialog
  ///
  /// In en, this message translates to:
  /// **'Trace de Trail\'s downloadable GPX doesn\'t include aid stations or checkpoints. Paste the race page URL to pull them in and snap them onto your track.'**
  String get dialogImportTraceDeTrailBody;

  /// AlertDialog title of the manual URL-entry import dialog
  ///
  /// In en, this message translates to:
  /// **'Import waypoints from Trace de Trail'**
  String get dialogImportTraceDeTrailTitle;

  /// FilledButton accepting the Trace de Trail enrichment dialog
  ///
  /// In en, this message translates to:
  /// **'Import waypoints'**
  String get dialogImportWaypointsButton;

  /// AlertDialog body of the New Route confirmation
  ///
  /// In en, this message translates to:
  /// **'Create a new empty route? Unsaved changes will be lost.'**
  String get dialogNewRouteBody;

  /// AlertDialog title confirming replacement of unsaved work
  ///
  /// In en, this message translates to:
  /// **'New Route'**
  String get dialogNewRouteTitle;

  /// TextField labelText in the Trace de Trail URL dialog
  ///
  /// In en, this message translates to:
  /// **'Race page URL'**
  String get dialogRacePageUrlLabel;

  /// confirm dialog body: remove track; track name interpolated inside quotes
  ///
  /// In en, this message translates to:
  /// **'Remove \"{name}\" from this view? This does not affect the original GPX file on disk.'**
  String dialogRemoveTrackBody(String name);

  /// confirm dialog title: remove track
  ///
  /// In en, this message translates to:
  /// **'Remove track?'**
  String get dialogRemoveTrackTitle;

  /// rename-track dialog title (own key, distinct from trackRenameTooltip on the edit icon)
  ///
  /// In en, this message translates to:
  /// **'Rename track'**
  String get dialogRenameTrackTitle;

  /// TextField hintText in route name dialog
  ///
  /// In en, this message translates to:
  /// **'Enter route name'**
  String get dialogRouteNameHint;

  /// dialog title: edit route name
  ///
  /// In en, this message translates to:
  /// **'Route Name'**
  String get dialogRouteNameTitle;

  /// AlertDialog body explaining the enrichment offer; the source URL is shown below it as data (SelectableText, line 689)
  ///
  /// In en, this message translates to:
  /// **'This GPX was exported from Trace de Trail, which strips the waypoints (aid stations, medical points, checkpoints, time controls…) when you download it. We can fetch them straight from the race page and snap them onto your track.'**
  String get dialogTraceDeTrailDetectedBody;

  /// AlertDialog title shown after import when GPX source URL is a Trace de Trail race page
  ///
  /// In en, this message translates to:
  /// **'Trace de Trail detected'**
  String get dialogTraceDeTrailDetectedTitle;

  /// dialog title: track color picker
  ///
  /// In en, this message translates to:
  /// **'Track color'**
  String get dialogTrackColorTitle;

  /// TextField hintText in rename track dialog
  ///
  /// In en, this message translates to:
  /// **'Track name'**
  String get dialogTrackNameHint;

  /// drawer menu item (Waypoints section), opens add-waypoint-by-distance dialog
  ///
  /// In en, this message translates to:
  /// **'Add by km…'**
  String get drawerAddByKm;

  /// drawer menu item (Waypoints section)
  ///
  /// In en, this message translates to:
  /// **'Auto-create from climbs'**
  String get drawerAutoCreateFromClimbs;

  /// drawer menu item (File section); 'Garmin' brand and 'FIT' format stay untranslated inside the message
  ///
  /// In en, this message translates to:
  /// **'Export FIT (Garmin course)'**
  String get drawerExportFit;

  /// drawer menu item (File section), disabled when no data loaded
  ///
  /// In en, this message translates to:
  /// **'Export GPX'**
  String get drawerExportGpx;

  /// drawer menu item (File section)
  ///
  /// In en, this message translates to:
  /// **'Export TCX (legacy)'**
  String get drawerExportTcx;

  /// drawer menu item (Waypoints section); 'Trace de Trail' is a product name, keep
  ///
  /// In en, this message translates to:
  /// **'Import from Trace de Trail…'**
  String get drawerImportFromTraceDeTrail;

  /// drawer menu item (File section); 'GPX' is a format name, keep
  ///
  /// In en, this message translates to:
  /// **'Import GPX…'**
  String get drawerImportGpx;

  /// drawer language tile
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get drawerLanguage;

  /// drawer menu item (File section), disabled when no data loaded
  ///
  /// In en, this message translates to:
  /// **'Merge GPX…'**
  String get drawerMergeGpx;

  /// drawer menu item (File section)
  ///
  /// In en, this message translates to:
  /// **'New route'**
  String get drawerNewRoute;

  /// drawer menu item below divider; opens GitHub issue in new tab
  ///
  /// In en, this message translates to:
  /// **'Request a feature'**
  String get drawerRequestFeature;

  /// drawer menu item (Route section)
  ///
  /// In en, this message translates to:
  /// **'Reverse direction'**
  String get drawerReverseDirection;

  /// drawer section header; rendered via label.toUpperCase() at line 404
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get drawerSectionFile;

  /// drawer section header; rendered uppercased at line 404
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get drawerSectionRoute;

  /// drawer section header above the waypoint actions
  ///
  /// In en, this message translates to:
  /// **'Waypoints'**
  String get drawerSectionWaypoints;

  /// Snackbar shown when only part of the course could be filled before the elevation service quota ran out
  ///
  /// In en, this message translates to:
  /// **'Added elevation to {filled} of {total} points — the rest hit the service limit, try again later'**
  String elevationFilledPartial(int filled, int total);

  /// Snackbar confirming how many points gained elevation
  ///
  /// In en, this message translates to:
  /// **'Added elevation to {count} points'**
  String elevationFilledSummary(int count);

  /// Snackbar shown when the elevation service call fails
  ///
  /// In en, this message translates to:
  /// **'Elevation lookup failed: {error}'**
  String errorElevationFailed(String error);

  /// red SnackBar in GPX export catch block
  ///
  /// In en, this message translates to:
  /// **'Failed to export: {error}'**
  String errorExportFailed(String error);

  /// red SnackBar in FIT export catch block
  ///
  /// In en, this message translates to:
  /// **'Failed to export FIT: {error}'**
  String errorExportFitFailed(String error);

  /// red SnackBar in TCX export catch block
  ///
  /// In en, this message translates to:
  /// **'Failed to export TCX: {error}'**
  String errorExportTcxFailed(String error);

  /// red SnackBar in catch block of the import flow; interpolates exception toString
  ///
  /// In en, this message translates to:
  /// **'Failed to import file: {error}'**
  String errorImportFailed(String error);

  /// Error SnackBar shown after confirm when the distance input cannot be parsed as a number
  ///
  /// In en, this message translates to:
  /// **'Enter a valid distance in km'**
  String get errorInvalidDistanceKm;

  /// red SnackBar in catch block of the merge flow
  ///
  /// In en, this message translates to:
  /// **'Failed to merge file: {error}'**
  String errorMergeFailed(String error);

  /// green SnackBar (4 s) after FIT download; 'Training → Courses → Import' is a Garmin Connect menu path — Czech should matc
  ///
  /// In en, this message translates to:
  /// **'FIT course exported — upload to Garmin Connect → Training → Courses → Import'**
  String get exportFitSuccess;

  /// green SnackBar after GPX download is triggered
  ///
  /// In en, this message translates to:
  /// **'GPX file exported successfully'**
  String get exportGpxSuccess;

  /// green SnackBar (3 s) after TCX download
  ///
  /// In en, this message translates to:
  /// **'TCX file exported — upload to Garmin Connect as course'**
  String get exportTcxSuccess;

  /// red SnackBar after Trace de Trail fetch error; message comes from TraceDeTrailImportException.message or error.toString(
  ///
  /// In en, this message translates to:
  /// **'Import failed: {message}'**
  String importErrorFailed(String message);

  /// green SnackBar after merge; original has TWO hand-rolled plurals ('track(s)' and 'file(s)') concatenated across adjacent
  ///
  /// In en, this message translates to:
  /// **'{trackCount, plural, one{Merged {trackCount} track from {fileCount, plural, one{{fileCount} file} other{{fileCount} files}}} other{Merged {trackCount} tracks from {fileCount, plural, one{{fileCount} file} other{{fileCount} files}}}}'**
  String importMergedSummary(int trackCount, int fileCount);

  /// amber SnackBar when the Trace de Trail page yielded zero waypoints
  ///
  /// In en, this message translates to:
  /// **'No waypoints found on that page'**
  String get importNoWaypointsFound;

  /// green SnackBar after successful Trace de Trail import; currently hand-rolled English plural
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Imported {count} waypoint} other{Imported {count} waypoints}}'**
  String importWaypointsImported(int count);

  /// language name, never translated
  ///
  /// In en, this message translates to:
  /// **'Čeština'**
  String get languageCzech;

  /// language name, never translated
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// Progress message while fetching elevation from the DEM service
  ///
  /// In en, this message translates to:
  /// **'Looking up elevation… {done} of {total} points'**
  String loadingFetchingElevation(int done, int total);

  /// blocking loading-dialog text while the network fetch runs
  ///
  /// In en, this message translates to:
  /// **'Fetching waypoints from Trace de Trail…'**
  String get loadingFetchingTraceDeTrail;

  /// default message of _LoadingController's ValueNotifier; visible only if show() is somehow reached without a message, but
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loadingGeneric;

  /// loading-dialog phase text when merging a single GPX file
  ///
  /// In en, this message translates to:
  /// **'Merging {fileName}…'**
  String loadingMergingFile(String fileName);

  /// loading-dialog phase text during multi-file merge; line 621 hardcodes current=1
  ///
  /// In en, this message translates to:
  /// **'Merging {current} of {total}: {fileName}…'**
  String loadingMergingFileOfTotal(int current, int total, String fileName);

  /// loading-dialog phase text while the OS file picker is open (import and merge flows)
  ///
  /// In en, this message translates to:
  /// **'Opening file…'**
  String get loadingOpeningFile;

  /// loading-dialog phase text when importing a single GPX file
  ///
  /// In en, this message translates to:
  /// **'Parsing {fileName}…'**
  String loadingParsingFile(String fileName);

  /// loading-dialog phase text during multi-file import; line 543 hardcodes current=1, line 549 uses i+1
  ///
  /// In en, this message translates to:
  /// **'Parsing {current} of {total}: {fileName}…'**
  String loadingParsingFileOfTotal(int current, int total, String fileName);

  /// loading-dialog phase text during file_picker byte read (import and merge flows)
  ///
  /// In en, this message translates to:
  /// **'Reading file…'**
  String get loadingReadingFile;

  /// Small pill button inside the edit-mode banner (add-waypoint mode); opens the add-waypoint-by-distance dialog
  ///
  /// In en, this message translates to:
  /// **'by km'**
  String get mapAddByKm;

  /// tooltip on the red finish badge at the route end on the map
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get mapFinishTooltip;

  /// Tooltip on the fit-screen map control button (bottom right)
  ///
  /// In en, this message translates to:
  /// **'Fit to route'**
  String get mapFitToRoute;

  /// Fallback text in the hover tooltip when the sampled track point has no elevation value
  ///
  /// In en, this message translates to:
  /// **'No elevation'**
  String get mapHoverNoElevation;

  /// CheckedPopupMenuItem label in the map layer menu when MAPY_API_KEY is configured; 'Mapy.com' brand stays verbatim
  ///
  /// In en, this message translates to:
  /// **'Outdoor (Mapy.com)'**
  String get mapLayerOutdoor;

  /// Disabled CheckedPopupMenuItem label in the map layer menu when MAPY_API_KEY is not configured
  ///
  /// In en, this message translates to:
  /// **'Outdoor (Mapy.com) — API key missing'**
  String get mapLayerOutdoorNoKey;

  /// CheckedPopupMenuItem label in the map layer menu; 'OpenTopoMap' brand stays verbatim
  ///
  /// In en, this message translates to:
  /// **'Topographic (OpenTopoMap)'**
  String get mapLayerTopographic;

  /// Edit-mode indicator banner text at top of map (EditMode.addPoint)
  ///
  /// In en, this message translates to:
  /// **'Click map to add track point'**
  String get mapModeAddPoint;

  /// Edit-mode indicator banner text at top of map (EditMode.addWaypoint)
  ///
  /// In en, this message translates to:
  /// **'Click map to add waypoint'**
  String get mapModeAddWaypoint;

  /// Edit-mode indicator banner text at top of map (EditMode.deletePoint)
  ///
  /// In en, this message translates to:
  /// **'Click a point to delete it'**
  String get mapModeDeletePoint;

  /// Edit-mode indicator banner text at top of map (EditMode.view)
  ///
  /// In en, this message translates to:
  /// **'View mode'**
  String get mapModeView;

  /// PopupMenuButton tooltip (1166) and disabled menu header item (1176) of the route color picker — single key reused
  ///
  /// In en, this message translates to:
  /// **'Route color'**
  String get mapRouteColor;

  /// tooltip on the green start badge at the route start on the map
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get mapStartTooltip;

  /// PopupMenuButton tooltip on the map layer switcher button
  ///
  /// In en, this message translates to:
  /// **'Map style'**
  String get mapStyleTooltip;

  /// Tooltip on the + map control button (bottom right)
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get mapZoomIn;

  /// Tooltip on the - map control button (bottom right)
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get mapZoomOut;

  /// Right-aligned hint text in the hover readout strip below the chart.
  ///
  /// In en, this message translates to:
  /// **'Hover or drag the chart to inspect'**
  String get profileHoverHint;

  /// profile detail defensive empty-state body when opened without data
  ///
  /// In en, this message translates to:
  /// **'No route loaded'**
  String get profileNoTrackLoaded;

  /// Empty-state text centered in the chart container when the elevation profile has no track points (profile.isEmpty branch
  ///
  /// In en, this message translates to:
  /// **'No track points'**
  String get profileNoTrackPoints;

  /// tooltip on expand button over the elevation profile chart
  ///
  /// In en, this message translates to:
  /// **'Open profile detail'**
  String get profileOpenDetailTooltip;

  /// AppBar title of the full-screen profile detail view. Used twice: as the title of the defensive no-data Scaffold (line 58
  ///
  /// In en, this message translates to:
  /// **'Elevation profile'**
  String get profileTitle;

  /// splits table row sub-label showing race cutoff time
  ///
  /// In en, this message translates to:
  /// **'cutoff {time}'**
  String splitCutoff(String time);

  /// splits table column header: cumulative distance
  ///
  /// In en, this message translates to:
  /// **'KM'**
  String get splitHeaderKm;

  /// splits table column header: leg distance to next waypoint
  ///
  /// In en, this message translates to:
  /// **'TO NEXT'**
  String get splitHeaderToNext;

  /// splits table column header (uppercase styling baked into the string)
  ///
  /// In en, this message translates to:
  /// **'WAYPOINT'**
  String get splitHeaderWaypoint;

  /// Splits tab empty-state subtitle when data is null
  ///
  /// In en, this message translates to:
  /// **'Load a GPX with waypoints to see a splits table.'**
  String get splitNoDataHint;

  /// Splits tab empty-state subtitle
  ///
  /// In en, this message translates to:
  /// **'Splits need a track to project waypoints onto.'**
  String get splitNoTrackHint;

  /// Splits tab empty-state title when there is no track to project onto
  ///
  /// In en, this message translates to:
  /// **'No track'**
  String get splitNoTrackTitle;

  /// Splits tab empty-state subtitle when waypoints list is empty; 'Trace de Trail' is a product name, keep as-is; 'Tools men
  ///
  /// In en, this message translates to:
  /// **'Add waypoints on the map or import them from Trace de Trail (Tools menu).'**
  String get splitNoWaypointsHint;

  /// Splits tab empty-state title (no data / no waypoints branches)
  ///
  /// In en, this message translates to:
  /// **'No waypoints'**
  String get splitNoWaypointsTitle;

  /// tooltip on the waypoint-count stat chip in the sidebar header
  ///
  /// In en, this message translates to:
  /// **'Waypoints'**
  String get statWaypointsTooltip;

  /// sidebar tab title
  ///
  /// In en, this message translates to:
  /// **'Climbs'**
  String get tabClimbs;

  /// sidebar tab title
  ///
  /// In en, this message translates to:
  /// **'Descents'**
  String get tabDescents;

  /// sidebar tab title (track points list)
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get tabPoints;

  /// sidebar tab title
  ///
  /// In en, this message translates to:
  /// **'Splits'**
  String get tabSplits;

  /// sidebar tab title
  ///
  /// In en, this message translates to:
  /// **'Tracks'**
  String get tabTracks;

  /// sidebar tab title
  ///
  /// In en, this message translates to:
  /// **'Waypoints'**
  String get tabWaypoints;

  /// tooltip wrapping the activity-type popup menu button in the toolbar
  ///
  /// In en, this message translates to:
  /// **'Activity type — drives climb grading and grade colors. Trail running uses steeper thresholds than cycling.'**
  String get toolbarActivityTooltip;

  /// visibility checkbox label in toolbar (abbreviated); also interpolated into the Show/Hide tooltip at line 1257
  ///
  /// In en, this message translates to:
  /// **'Track pts'**
  String get toolbarCheckTrackPts;

  /// toolbar visibility checkbox label for waypoints; composed into toolbarTooltipShow/Hide
  ///
  /// In en, this message translates to:
  /// **'Waypoints'**
  String get toolbarCheckWaypoints;

  /// tooltip on hamburger IconButton that opens the drawer
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get toolbarMenuTooltip;

  /// edit-mode toggle label (adds a track point); also used as tooltip via _ToolbarToggle line 1089
  ///
  /// In en, this message translates to:
  /// **'Add Point'**
  String get toolbarModeAddPoint;

  /// edit-mode toggle label (add-waypoint mode); also used as tooltip via _ToolbarToggle
  ///
  /// In en, this message translates to:
  /// **'Add Waypoint'**
  String get toolbarModeAddWaypoint;

  /// edit-mode toggle label (delete-point mode, red accent); also used as tooltip via _ToolbarToggle line 1089. Translated as
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get toolbarModeDelete;

  /// edit-mode toggle label in toolbar; also reused as its tooltip via _ToolbarToggle (line 1089); icon-only below 760px so t
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get toolbarModeView;

  /// tooltip on theme toggle IconButton when light mode is active (same ternary expression)
  ///
  /// In en, this message translates to:
  /// **'Switch to dark mode'**
  String get toolbarSwitchToDarkMode;

  /// tooltip on theme toggle IconButton when dark mode is active
  ///
  /// In en, this message translates to:
  /// **'Switch to light mode'**
  String get toolbarSwitchToLightMode;

  /// tooltip on _ToolbarCheck when item is visible; counterpart of toolbarTooltipShow
  ///
  /// In en, this message translates to:
  /// **'Hide {item}'**
  String toolbarTooltipHide(String item);

  /// tooltip on _ToolbarCheck when item is hidden; currently built by string concatenation '${isChecked ? "Hide" : "Show"} $l
  ///
  /// In en, this message translates to:
  /// **'Show {item}'**
  String toolbarTooltipShow(String item);

  /// tooltip on track color swatch button
  ///
  /// In en, this message translates to:
  /// **'Change color'**
  String get trackChangeColorTooltip;

  /// fallback display name for an unnamed track; also seeds the rename dialog, so it may end up as the track name in exported GPX (freeform user data, never parsed)
  ///
  /// In en, this message translates to:
  /// **'Track {number}'**
  String trackDefaultName(int number);

  /// tooltip on distance stat in track tile
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get trackDistanceTooltip;

  /// tooltip on pencil IconButton next to route name
  ///
  /// In en, this message translates to:
  /// **'Edit name'**
  String get trackEditNameTooltip;

  /// Tracks tab empty-state subtitle; references menu item names defined in another file
  ///
  /// In en, this message translates to:
  /// **'Use Import GPX or Merge GPX from the menu to add tracks.'**
  String get trackEmptyHint;

  /// Tracks tab empty-state title
  ///
  /// In en, this message translates to:
  /// **'No tracks loaded'**
  String get trackEmptyTitle;

  /// Label on the same mobile bottom panel header when the panel is expanded; tapping it collapses the panel back to the 48 p
  ///
  /// In en, this message translates to:
  /// **'Hide details'**
  String get trackHideDetails;

  /// tooltip on visibility eye button when track is visible (ternary)
  ///
  /// In en, this message translates to:
  /// **'Hide track'**
  String get trackHideTooltip;

  /// Points tab empty-state subtitle; references the add-point tool named elsewhere
  ///
  /// In en, this message translates to:
  /// **'Use the add point tool to place points on the map'**
  String get trackNoPointsHint;

  /// Points tab empty-state title
  ///
  /// In en, this message translates to:
  /// **'No track points yet'**
  String get trackNoPointsTitle;

  /// track point tile detail line: elevation
  ///
  /// In en, this message translates to:
  /// **'Ele: {elevation}m'**
  String trackPointElevation(int elevation);

  /// tooltip on close button in track point tile
  ///
  /// In en, this message translates to:
  /// **'Remove point'**
  String get trackPointRemoveTooltip;

  /// stat chip label: track point count ('1500 pts') in route stats header and per-track tile
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} pt} other{{count} pts}}'**
  String trackPointsCount(int count);

  /// tooltip on track-point-count stat chip
  ///
  /// In en, this message translates to:
  /// **'Track points'**
  String get trackPointsTooltip;

  /// tooltip on close button in track tile
  ///
  /// In en, this message translates to:
  /// **'Remove track'**
  String get trackRemoveTooltip;

  /// tooltip on edit button in track tile
  ///
  /// In en, this message translates to:
  /// **'Rename track'**
  String get trackRenameTooltip;

  /// Label on the collapsed mobile bottom panel header (next to a route icon); tapping it expands the panel showing route sta
  ///
  /// In en, this message translates to:
  /// **'Route details'**
  String get trackRouteDetails;

  /// track tile footer when track has multiple segments
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} segment} other{{count} segments}}'**
  String trackSegmentsCount(int count);

  /// tooltip on visibility eye button when track is hidden (ternary)
  ///
  /// In en, this message translates to:
  /// **'Show track'**
  String get trackShowTooltip;

  /// tooltip on distance stat chip in route stats header
  ///
  /// In en, this message translates to:
  /// **'Total distance'**
  String get trackTotalDistanceTooltip;

  /// fallback route name in stats header when GPX <name> and filename are both blank
  ///
  /// In en, this message translates to:
  /// **'Untitled Route'**
  String get trackUntitledRoute;

  /// Checkbox label at the bottom of the welcome dialog
  ///
  /// In en, this message translates to:
  /// **'Don\'t show this again'**
  String get welcomeDontShowAgain;

  /// Welcome dialog feature bullet (icon + text row)
  ///
  /// In en, this message translates to:
  /// **'Edit tracks and waypoints directly on the map.'**
  String get welcomeFeatureEditTracks;

  /// Welcome dialog feature bullet; Dart adjacent-string concatenation across 2 lines
  ///
  /// In en, this message translates to:
  /// **'Interactive elevation profile with climb detection and cycling-style category badges.'**
  String get welcomeFeatureElevationProfile;

  /// Welcome dialog feature bullet; Garmin is a product name, 'course points' is a Garmin feature term kept in English
  ///
  /// In en, this message translates to:
  /// **'Garmin course-point compatible GPX export.'**
  String get welcomeFeatureGarminExport;

  /// Welcome dialog feature bullet referencing a menu path; product name Trace de Trail must stay verbatim; the menu path tex
  ///
  /// In en, this message translates to:
  /// **'One-click Trace de Trail waypoint import (Tools → Import waypoints from Trace de Trail).'**
  String get welcomeFeatureTraceDeTrailImport;

  /// Primary FilledButton that closes the welcome dialog
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get welcomeGetStarted;

  /// sidebar empty-state subtitle under welcomeNoRouteLoaded
  ///
  /// In en, this message translates to:
  /// **'Import a GPX file or create a new route to get started'**
  String get welcomeImportHint;

  /// Welcome dialog intro paragraph (body text under the title); Dart adjacent-string concatenation across 3 lines
  ///
  /// In en, this message translates to:
  /// **'A lightweight GPX route editor for trail runners and hikers. Plan, tweak and annotate tracks straight in your browser — no install required.'**
  String get welcomeIntro;

  /// sidebar empty-state title when no GPX data is loaded
  ///
  /// In en, this message translates to:
  /// **'No route loaded'**
  String get welcomeNoRouteLoaded;

  /// Support/donation banner text inside the welcome dialog (next to the Ko-fi button); Dart adjacent-string concatenation ac
  ///
  /// In en, this message translates to:
  /// **'GPXR is free and open source. If it helped you, a coffee keeps it maintained.'**
  String get welcomeSupportText;

  /// Welcome dialog title text (header row next to the app icon)
  ///
  /// In en, this message translates to:
  /// **'Welcome to GPXR'**
  String get welcomeTitle;

  /// FilledButton label in Waypoints tab empty state, opens add-waypoint-by-distance dialog
  ///
  /// In en, this message translates to:
  /// **'Add by km'**
  String get wptAddByKmButton;

  /// Warning SnackBar (amber background) shown when the dialog is invoked with no track loaded / empty elevation profile
  ///
  /// In en, this message translates to:
  /// **'Load a track first so we know where the km-marks are'**
  String get wptAddByKmNoTrack;

  /// AlertDialog title; same wording as the drawer menu entry that opens this dialog — should share one key
  ///
  /// In en, this message translates to:
  /// **'Add waypoint by km'**
  String get wptAddByKmTitle;

  /// Secondary info line at the top of the dialog body showing total track length
  ///
  /// In en, this message translates to:
  /// **'Track length: {km} km'**
  String wptAddByKmTrackLength(String km);

  /// green SnackBar after auto-create from climbs; currently hand-rolled English plural "waypoint${added == 1 ? '' : 's'}"
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Added {count} summit waypoint} other{Added {count} summit waypoints}}'**
  String wptAddedSummitWaypoints(int count);

  /// waypoint tile detail fragment: cumulative distance along track ('@ 12.5 km')
  ///
  /// In en, this message translates to:
  /// **'@ {distance}'**
  String wptAtDistance(String distance);

  /// stat chip label: waypoint count ('12 wpts') in route stats header
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} wpt} other{{count} wpts}}'**
  String wptCount(int count);

  /// TextField helperText in edit waypoint dialog
  ///
  /// In en, this message translates to:
  /// **'Race cutoff time at this waypoint'**
  String get wptCutoffHelper;

  /// TextField hintText for cutoff time format examples ('or' is translatable)
  ///
  /// In en, this message translates to:
  /// **'12:30 or 4:15:00'**
  String get wptCutoffHint;

  /// TextField labelText in edit waypoint dialog
  ///
  /// In en, this message translates to:
  /// **'Cutoff (optional)'**
  String get wptCutoffLabel;

  /// Default generated waypoint name when the user leaves Name empty, e.g. 'Aid station 3'; typeLabel must be the localized W
  ///
  /// In en, this message translates to:
  /// **'{typeLabel} {number}'**
  String wptDefaultName(String typeLabel, int number);

  /// default display name for unnamed aid-station waypoint in splits table
  ///
  /// In en, this message translates to:
  /// **'Aid station'**
  String get wptDefaultNameAidStation;

  /// default display name for unnamed generic waypoint in splits table
  ///
  /// In en, this message translates to:
  /// **'Waypoint'**
  String get wptDefaultNameGeneric;

  /// TextField helperText in edit waypoint dialog; length pre-formatted with toStringAsFixed(2)
  ///
  /// In en, this message translates to:
  /// **'Track length: {length} km — change to slide along route'**
  String wptDistanceHelper(String length);

  /// TextField hintText; Czech uses decimal comma (input parser accepts comma, line 1301)
  ///
  /// In en, this message translates to:
  /// **'e.g. 12.5'**
  String get wptDistanceHint;

  /// TextField labelText in edit waypoint dialog
  ///
  /// In en, this message translates to:
  /// **'Distance (km)'**
  String get wptDistanceLabel;

  /// tooltip on the edit icon in a waypoint tile (distinct from dialogEditWaypointTitle)
  ///
  /// In en, this message translates to:
  /// **'Edit Waypoint'**
  String get wptEditTooltip;

  /// Waypoints tab empty-state subtitle
  ///
  /// In en, this message translates to:
  /// **'Add stops like aid stations, summits, or water sources'**
  String get wptEmptyHint;

  /// Waypoints tab empty-state title
  ///
  /// In en, this message translates to:
  /// **'No waypoints yet'**
  String get wptEmptyTitle;

  /// TextField hintText for the waypoint name in the Add Waypoint dialog
  ///
  /// In en, this message translates to:
  /// **'e.g. Aid Station 1'**
  String get wptNameHint;

  /// TextField labelText for the optional waypoint name
  ///
  /// In en, this message translates to:
  /// **'Name (optional)'**
  String get wptNameOptionalLabel;

  /// amber SnackBar after 'Auto-create from climbs' when nothing was added
  ///
  /// In en, this message translates to:
  /// **'No new climbs found to mark'**
  String get wptNoNewClimbsFound;

  /// waypoint tile warning fragment when waypoint is off-track
  ///
  /// In en, this message translates to:
  /// **'{meters}m off'**
  String wptOffTrackMeters(int meters);

  /// tooltip on close button in waypoint tile
  ///
  /// In en, this message translates to:
  /// **'Remove waypoint'**
  String get wptRemoveTooltip;

  /// tooltip on snap-to-track button for off-track waypoints
  ///
  /// In en, this message translates to:
  /// **'Snap to track'**
  String get wptSnapTooltip;

  /// WaypointType enum display label — waypoint type picker/dropdown, waypoint list, default generated names
  ///
  /// In en, this message translates to:
  /// **'Aid Station'**
  String get wptTypeAidStation;

  /// default display name for unnamed camp waypoint in splits table
  ///
  /// In en, this message translates to:
  /// **'Camp'**
  String get wptTypeCamp;

  /// default display name for unnamed danger waypoint in splits table
  ///
  /// In en, this message translates to:
  /// **'Danger'**
  String get wptTypeDanger;

  /// default display name for unnamed finish waypoint in splits table
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get wptTypeFinish;

  /// default display name for unnamed food waypoint in splits table
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get wptTypeFood;

  /// WaypointType enum display label (WaypointType.label) — waypoint type picker/dropdown, waypoint list, and base for defaul
  ///
  /// In en, this message translates to:
  /// **'Generic'**
  String get wptTypeGeneric;

  /// default display name for unnamed info waypoint in splits table
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get wptTypeInfo;

  /// section label above waypoint type chips in edit waypoint dialog
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get wptTypeLabel;

  /// default display name for unnamed medical waypoint in splits table
  ///
  /// In en, this message translates to:
  /// **'Medical'**
  String get wptTypeMedical;

  /// default display name for unnamed parking waypoint in splits table
  ///
  /// In en, this message translates to:
  /// **'Parking'**
  String get wptTypeParking;

  /// default display name for unnamed start waypoint in splits table
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get wptTypeStart;

  /// default display name for unnamed summit waypoint in splits table
  ///
  /// In en, this message translates to:
  /// **'Summit'**
  String get wptTypeSummit;

  /// default display name for unnamed water waypoint in splits table
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get wptTypeWater;

  /// fallback waypoint name in waypoint tile when name is null
  ///
  /// In en, this message translates to:
  /// **'Unnamed'**
  String get wptUnnamed;

  /// Button label opening the add-waypoint-by-place-search dialog
  ///
  /// In en, this message translates to:
  /// **'Search place'**
  String get wptAddByPlaceButton;

  /// AlertDialog title; same wording as the drawer menu entry that opens this dialog
  ///
  /// In en, this message translates to:
  /// **'Add waypoint by place'**
  String get wptAddByPlaceTitle;

  /// Help text at the top of the place-search dialog explaining proximity bias
  ///
  /// In en, this message translates to:
  /// **'Search a place or POI by name. Results are ranked near the current map view — pan the map to search elsewhere.'**
  String get wptAddByPlaceHelp;

  /// Warning SnackBar shown when MAPY_API_KEY is missing so search cannot run
  ///
  /// In en, this message translates to:
  /// **'Place search needs a Mapy.com API key'**
  String get wptAddByPlaceNoKey;

  /// TextField label for the place-search query input
  ///
  /// In en, this message translates to:
  /// **'Place name'**
  String get wptPlaceQueryLabel;

  /// TextField hint showing example POI queries
  ///
  /// In en, this message translates to:
  /// **'e.g. Studánka, rozhledna, parking'**
  String get wptPlaceQueryHint;

  /// Shown when the suggest API returns an empty list for a non-empty query
  ///
  /// In en, this message translates to:
  /// **'No places found — try a different name'**
  String get wptPlaceNoResults;

  /// Confirmation line when the picked place lies within snap tolerance of the track
  ///
  /// In en, this message translates to:
  /// **'On route at {km} km — snapped to the track'**
  String wptPlaceSnapped(String km);

  /// Warning shown when the picked place lies beyond snap tolerance from the track
  ///
  /// In en, this message translates to:
  /// **'{meters} m off the route (nearest point at {km} km). The waypoint keeps the real position of the place.'**
  String wptPlaceOffTrack(String meters, String km);

  /// Drawer menu entry opening the add-waypoint-by-place-search dialog
  ///
  /// In en, this message translates to:
  /// **'Add by place…'**
  String get drawerAddByPlace;

  /// Compact inline label on the map's waypoint-mode badge opening place search
  ///
  /// In en, this message translates to:
  /// **'by place'**
  String get mapAddByPlace;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['cs', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'cs':
      return AppLocalizationsCs();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
