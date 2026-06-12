import '../models/gpx_models.dart';
import '../utils/climb_detector.dart';
import '../utils/descent_detector.dart';
import 'generated/app_localizations.dart';

/// Localized display names for the data-model enums. The enums keep
/// their English `label` fields because those double as data:
/// WaypointType parsing matches incoming `<sym>`/`<type>` strings
/// against label/aliases on import. Waypoint/track *names* are
/// freeform user data that is never parsed, so generated default
/// names may safely use these localized labels. Everything the UI
/// displays goes through these extensions.
extension WaypointTypeL10n on WaypointType {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case WaypointType.generic:
        return l10n.wptTypeGeneric;
      case WaypointType.aidStation:
        return l10n.wptTypeAidStation;
      case WaypointType.medical:
        return l10n.wptTypeMedical;
      case WaypointType.water:
        return l10n.wptTypeWater;
      case WaypointType.food:
        return l10n.wptTypeFood;
      case WaypointType.summit:
        return l10n.wptTypeSummit;
      case WaypointType.camp:
        return l10n.wptTypeCamp;
      case WaypointType.parking:
        return l10n.wptTypeParking;
      case WaypointType.danger:
        return l10n.wptTypeDanger;
      case WaypointType.info:
        return l10n.wptTypeInfo;
      case WaypointType.start:
        return l10n.wptTypeStart;
      case WaypointType.finish:
        return l10n.wptTypeFinish;
    }
  }
}

extension ActivityTypeL10n on ActivityType {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case ActivityType.trailRun:
        return l10n.activityTrailRun;
      case ActivityType.bike:
        return l10n.activityBike;
    }
  }
}

// Climb and descent categories share one set of keys — the English
// labels are identical and the Czech badge wording works for both.
extension ClimbCategoryL10n on ClimbCategory {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case ClimbCategory.cat4:
        return l10n.climbCategoryCat4;
      case ClimbCategory.cat3:
        return l10n.climbCategoryCat3;
      case ClimbCategory.cat2:
        return l10n.climbCategoryCat2;
      case ClimbCategory.cat1:
        return l10n.climbCategoryCat1;
      case ClimbCategory.hc:
        return l10n.climbCategoryHc;
      case ClimbCategory.easy:
        return l10n.climbCategoryEasy;
      case ClimbCategory.moderate:
        return l10n.climbCategoryModerate;
      case ClimbCategory.hard:
        return l10n.climbCategoryHard;
      case ClimbCategory.veryHard:
        return l10n.climbCategoryVeryHard;
      case ClimbCategory.brutal:
        return l10n.climbCategoryBrutal;
    }
  }
}

extension DescentCategoryL10n on DescentCategory {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case DescentCategory.cat4:
        return l10n.climbCategoryCat4;
      case DescentCategory.cat3:
        return l10n.climbCategoryCat3;
      case DescentCategory.cat2:
        return l10n.climbCategoryCat2;
      case DescentCategory.cat1:
        return l10n.climbCategoryCat1;
      case DescentCategory.hc:
        return l10n.climbCategoryHc;
      case DescentCategory.easy:
        return l10n.climbCategoryEasy;
      case DescentCategory.moderate:
        return l10n.climbCategoryModerate;
      case DescentCategory.hard:
        return l10n.climbCategoryHard;
      case DescentCategory.veryHard:
        return l10n.climbCategoryVeryHard;
      case DescentCategory.brutal:
        return l10n.climbCategoryBrutal;
    }
  }
}
