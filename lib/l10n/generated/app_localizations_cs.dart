// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get activityBike => 'Kolo';

  @override
  String get activityTrailRun => 'Trailový běh';

  @override
  String get appTitle => 'GPXR - editor GPX tras';

  @override
  String get chartNoElevationData => 'Žádná výšková data';

  @override
  String get climbAvgGradeTooltip => 'Prům. sklon';

  @override
  String get climbCategoryBrutal => 'Brutální';

  @override
  String get climbCategoryCat1 => 'Kat. 1';

  @override
  String get climbCategoryCat2 => 'Kat. 2';

  @override
  String get climbCategoryCat3 => 'Kat. 3';

  @override
  String get climbCategoryCat4 => 'Kat. 4';

  @override
  String get climbCategoryEasy => 'Lehké';

  @override
  String get climbCategoryHard => 'Těžké';

  @override
  String get climbCategoryHc => 'HC';

  @override
  String get climbCategoryModerate => 'Střední';

  @override
  String get climbCategoryVeryHard => 'Velmi těžké';

  @override
  String climbDefaultName(int number) {
    return 'Stoupání $number';
  }

  @override
  String climbElevationRange(int start, int end) {
    return '$start → $end m';
  }

  @override
  String get climbEmptyHint =>
      'Trasa je poměrně plochá — stoupání s nastoupáním pod 30 m nebo délkou pod 300 m se ignorují.';

  @override
  String get climbEmptyTitle => 'Žádná významná stoupání';

  @override
  String climbMaxGrade(String grade) {
    return 'Max. $grade %';
  }

  @override
  String get climbNoElevationHint =>
      'Pro analýzu stoupání importujte GPX s výškovými daty.';

  @override
  String get climbNoElevationTitle => 'Žádná výšková data';

  @override
  String get commonAdd => 'Přidat';

  @override
  String get commonCancel => 'Zrušit';

  @override
  String get commonDescriptionLabel => 'Popis';

  @override
  String get commonElevationGain => 'Nastoupáno';

  @override
  String get commonElevationLoss => 'Naklesáno';

  @override
  String commonGainMeters(int value) {
    return '+$value m';
  }

  @override
  String get commonImport => 'Importovat';

  @override
  String get commonLengthTooltip => 'Délka';

  @override
  String commonLossMeters(int value) {
    return '−$value m';
  }

  @override
  String get commonNameLabel => 'Název';

  @override
  String get commonRemove => 'Odebrat';

  @override
  String get commonSave => 'Uložit';

  @override
  String get commonSkip => 'Přeskočit';

  @override
  String get descentAvgGradeTooltip => 'Prům. sklon klesání';

  @override
  String descentDefaultName(int number) {
    return 'Klesání $number';
  }

  @override
  String get descentEmptyHint =>
      'Trasa je poměrně plochá — klesání s naklesáním pod 30 m nebo délkou pod 300 m se ignorují.';

  @override
  String get descentEmptyTitle => 'Žádná významná klesání';

  @override
  String get descentKneeImpactTooltip => 'Odhadovaná zátěž kolen';

  @override
  String descentMaxGrade(String grade) {
    return 'Max. −$grade %';
  }

  @override
  String get descentNoElevationHint =>
      'Pro analýzu klesání importujte GPX s výškovými daty.';

  @override
  String get descentSeverityTooltip => 'Náročnost klesání';

  @override
  String get dialogAddWaypointTitle => 'Přidat bod';

  @override
  String get dialogCreateNewButton => 'Vytvořit novou';

  @override
  String get dialogEditWaypointTitle => 'Upravit bod';

  @override
  String get dialogFillElevationBody =>
      'Tato trasa nemá data o nadmořské výšce, takže chybí výškový profil. GPXR může pro každý bod zjistit výšku terénu z veřejné výškové služby (Open-Meteo, Copernicus DEM 90m).';

  @override
  String get dialogFillElevationConfirm => 'Zjistit převýšení';

  @override
  String get dialogFillElevationDecline => 'Teď ne';

  @override
  String get dialogFillElevationPrivacy =>
      'Souřadnice trasy budou odeslány této službě třetí strany.';

  @override
  String get dialogFillElevationTitle => 'Doplnit data o převýšení?';

  @override
  String get dialogImportTraceDeTrailBody =>
      'GPX ke stažení z Trace de Trail neobsahuje občerstvovací stanice ani kontrolní body. Vložte URL stránky závodu a my je načteme a přichytíme na vaši trasu.';

  @override
  String get dialogImportTraceDeTrailTitle => 'Import bodů z Trace de Trail';

  @override
  String get dialogImportWaypointsButton => 'Importovat body';

  @override
  String get dialogNewRouteBody =>
      'Vytvořit novou prázdnou trasu? Neuložené změny budou ztraceny.';

  @override
  String get dialogNewRouteTitle => 'Nová trasa';

  @override
  String get dialogRacePageUrlLabel => 'URL stránky závodu';

  @override
  String dialogRemoveTrackBody(String name) {
    return 'Odebrat „$name“ z tohoto zobrazení? Původní soubor GPX na disku zůstane beze změny.';
  }

  @override
  String get dialogRemoveTrackTitle => 'Odebrat trasu?';

  @override
  String get dialogRenameTrackTitle => 'Přejmenovat trasu';

  @override
  String get dialogRouteNameHint => 'Zadejte název trasy';

  @override
  String get dialogRouteNameTitle => 'Název trasy';

  @override
  String get dialogTraceDeTrailDetectedBody =>
      'Tento GPX byl exportován z Trace de Trail, který při stažení odstraňuje body (občerstvovací stanice, zdravotníky, kontrolní body, časové kontroly…). Můžeme je načíst přímo ze stránky závodu a přichytit je na vaši trasu.';

  @override
  String get dialogTraceDeTrailDetectedTitle => 'Zjištěn Trace de Trail';

  @override
  String get dialogTrackColorTitle => 'Barva trasy';

  @override
  String get dialogTrackNameHint => 'Název trasy';

  @override
  String get drawerAddByKm => 'Přidat podle km…';

  @override
  String get drawerAutoCreateFromClimbs => 'Automaticky vytvořit ze stoupání';

  @override
  String get drawerExportFit => 'Export FIT (trasa pro Garmin)';

  @override
  String get drawerExportGpx => 'Export GPX';

  @override
  String get drawerExportTcx => 'Export TCX (starší formát)';

  @override
  String get drawerImportFromTraceDeTrail => 'Import z Trace de Trail…';

  @override
  String get drawerImportGpx => 'Import GPX…';

  @override
  String get drawerLanguage => 'Jazyk';

  @override
  String get drawerMergeGpx => 'Sloučit GPX…';

  @override
  String get drawerNewRoute => 'Nová trasa';

  @override
  String get drawerRequestFeature => 'Navrhnout funkci';

  @override
  String get drawerReverseDirection => 'Obrátit směr trasy';

  @override
  String get drawerSectionFile => 'Soubor';

  @override
  String get drawerSectionRoute => 'Trasa';

  @override
  String get drawerSectionWaypoints => 'Body';

  @override
  String elevationFilledPartial(int filled, int total) {
    return 'Převýšení doplněno u $filled z $total bodů — na zbytek nestačil limit služby, zkuste to později';
  }

  @override
  String elevationFilledSummary(int count) {
    return 'Převýšení doplněno u $count bodů';
  }

  @override
  String errorElevationFailed(String error) {
    return 'Zjištění převýšení selhalo: $error';
  }

  @override
  String errorExportFailed(String error) {
    return 'Export se nezdařil: $error';
  }

  @override
  String errorExportFitFailed(String error) {
    return 'Export FIT se nezdařil: $error';
  }

  @override
  String errorExportTcxFailed(String error) {
    return 'Export TCX se nezdařil: $error';
  }

  @override
  String errorImportFailed(String error) {
    return 'Import souboru se nezdařil: $error';
  }

  @override
  String get errorInvalidDistanceKm => 'Zadejte platnou vzdálenost v km';

  @override
  String errorMergeFailed(String error) {
    return 'Sloučení souboru se nezdařilo: $error';
  }

  @override
  String get exportFitSuccess =>
      'Trasa FIT exportována — nahrajte do Garmin Connect → Trénink → Trasy → Import';

  @override
  String get exportGpxSuccess => 'Soubor GPX byl úspěšně exportován';

  @override
  String get exportTcxSuccess =>
      'Soubor TCX exportován — nahrajte do Garmin Connect jako trasu';

  @override
  String importErrorFailed(String message) {
    return 'Import se nezdařil: $message';
  }

  @override
  String importMergedSummary(int trackCount, int fileCount) {
    String _temp0 = intl.Intl.pluralLogic(
      fileCount,
      locale: localeName,
      other: '$fileCount souborů',
      many: '$fileCount souboru',
      few: '$fileCount souborů',
      one: '$fileCount souboru',
    );
    String _temp1 = intl.Intl.pluralLogic(
      fileCount,
      locale: localeName,
      other: '$fileCount souborů',
      many: '$fileCount souboru',
      few: '$fileCount souborů',
      one: '$fileCount souboru',
    );
    String _temp2 = intl.Intl.pluralLogic(
      fileCount,
      locale: localeName,
      other: '$fileCount souborů',
      many: '$fileCount souboru',
      few: '$fileCount souborů',
      one: '$fileCount souboru',
    );
    String _temp3 = intl.Intl.pluralLogic(
      fileCount,
      locale: localeName,
      other: '$fileCount souborů',
      many: '$fileCount souboru',
      few: '$fileCount souborů',
      one: '$fileCount souboru',
    );
    String _temp4 = intl.Intl.pluralLogic(
      trackCount,
      locale: localeName,
      other: 'Sloučeno $trackCount tras z $_temp0',
      many: 'Sloučeno $trackCount trasy z $_temp1',
      few: 'Sloučeny $trackCount trasy z $_temp2',
      one: 'Sloučena $trackCount trasa z $_temp3',
    );
    return '$_temp4';
  }

  @override
  String get importNoWaypointsFound => 'Na stránce nebyly nalezeny žádné body';

  @override
  String importWaypointsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importováno $count bodů',
      many: 'Importováno $count bodu',
      few: 'Importovány $count body',
      one: 'Importován $count bod',
    );
    return '$_temp0';
  }

  @override
  String get languageCzech => 'Čeština';

  @override
  String get languageEnglish => 'English';

  @override
  String loadingFetchingElevation(int done, int total) {
    return 'Zjišťuji převýšení… $done z $total bodů';
  }

  @override
  String get loadingFetchingTraceDeTrail => 'Načítání bodů z Trace de Trail…';

  @override
  String get loadingGeneric => 'Načítání…';

  @override
  String loadingMergingFile(String fileName) {
    return 'Slučování $fileName…';
  }

  @override
  String loadingMergingFileOfTotal(int current, int total, String fileName) {
    return 'Slučování $current z $total: $fileName…';
  }

  @override
  String get loadingOpeningFile => 'Otevírání souboru…';

  @override
  String loadingParsingFile(String fileName) {
    return 'Zpracování souboru $fileName…';
  }

  @override
  String loadingParsingFileOfTotal(int current, int total, String fileName) {
    return 'Zpracování $current z $total: $fileName…';
  }

  @override
  String get loadingReadingFile => 'Načítání souboru…';

  @override
  String get mapAddByKm => 'podle km';

  @override
  String get mapFinishTooltip => 'Cíl';

  @override
  String get mapFitToRoute => 'Zobrazit celou trasu';

  @override
  String get mapHoverNoElevation => 'Bez výškových dat';

  @override
  String get mapLayerOutdoor => 'Outdoorový (Mapy.com)';

  @override
  String get mapLayerOutdoorNoKey => 'Outdoorový (Mapy.com) — chybí API klíč';

  @override
  String get mapLayerTopographic => 'Topografický (OpenTopoMap)';

  @override
  String get mapModeAddPoint => 'Kliknutím do mapy přidáte bod trasy';

  @override
  String get mapModeAddWaypoint => 'Kliknutím do mapy přidáte bod';

  @override
  String get mapModeDeletePoint => 'Kliknutím na bod jej smažete';

  @override
  String get mapModeView => 'Režim prohlížení';

  @override
  String get mapRouteColor => 'Barva trasy';

  @override
  String get mapStartTooltip => 'Start';

  @override
  String get mapStyleTooltip => 'Mapový podklad';

  @override
  String get mapZoomIn => 'Přiblížit';

  @override
  String get mapZoomOut => 'Oddálit';

  @override
  String get profileHoverHint =>
      'Najetím myší nebo tažením po grafu zobrazíte detaily';

  @override
  String get profileNoTrackLoaded => 'Není načtena žádná trasa';

  @override
  String get profileNoTrackPoints => 'Žádné body trasy';

  @override
  String get profileOpenDetailTooltip => 'Otevřít detail profilu';

  @override
  String get profileTitle => 'Výškový profil';

  @override
  String splitCutoff(String time) {
    return 'časový limit $time';
  }

  @override
  String get splitHeaderKm => 'KM';

  @override
  String get splitHeaderToNext => 'DO DALŠÍHO';

  @override
  String get splitHeaderWaypoint => 'BOD';

  @override
  String get splitNoDataHint => 'Pro tabulku mezičasů načtěte GPX s body.';

  @override
  String get splitNoTrackHint =>
      'Mezičasy vyžadují trasu, na kterou se body promítnou.';

  @override
  String get splitNoTrackTitle => 'Žádná trasa';

  @override
  String get splitNoWaypointsHint =>
      'Přidejte body na mapě nebo je importujte z Trace de Trail (nabídka Nástroje).';

  @override
  String get splitNoWaypointsTitle => 'Žádné body';

  @override
  String get statWaypointsTooltip => 'Body';

  @override
  String get tabClimbs => 'Stoupání';

  @override
  String get tabDescents => 'Klesání';

  @override
  String get tabPoints => 'Body trasy';

  @override
  String get tabSplits => 'Mezičasy';

  @override
  String get tabTracks => 'Trasy';

  @override
  String get tabWaypoints => 'Body';

  @override
  String get toolbarActivityTooltip =>
      'Typ aktivity — určuje kategorizaci stoupání a barvy sklonu. Trailový běh používá strmější prahy než cyklistika.';

  @override
  String get toolbarCheckTrackPts => 'Body trasy';

  @override
  String get toolbarCheckWaypoints => 'Body';

  @override
  String get toolbarMenuTooltip => 'Nabídka';

  @override
  String get toolbarModeAddPoint => 'Přidat bod trasy';

  @override
  String get toolbarModeAddWaypoint => 'Přidat zastávku';

  @override
  String get toolbarModeDelete => 'Mazání';

  @override
  String get toolbarModeView => 'Prohlížení';

  @override
  String get toolbarSwitchToDarkMode => 'Přepnout na tmavý režim';

  @override
  String get toolbarSwitchToLightMode => 'Přepnout na světlý režim';

  @override
  String toolbarTooltipHide(String item) {
    return 'Skrýt $item';
  }

  @override
  String toolbarTooltipShow(String item) {
    return 'Zobrazit $item';
  }

  @override
  String get trackChangeColorTooltip => 'Změnit barvu';

  @override
  String trackDefaultName(int number) {
    return 'Trasa $number';
  }

  @override
  String get trackDistanceTooltip => 'Vzdálenost';

  @override
  String get trackEditNameTooltip => 'Upravit název';

  @override
  String get trackEmptyHint =>
      'Trasy přidáte pomocí Import GPX nebo Sloučit GPX v nabídce.';

  @override
  String get trackEmptyTitle => 'Nejsou načteny žádné trasy';

  @override
  String get trackHideDetails => 'Skrýt detaily';

  @override
  String get trackHideTooltip => 'Skrýt trasu';

  @override
  String get trackNoPointsHint =>
      'Body umístíte na mapu nástrojem pro přidání bodu';

  @override
  String get trackNoPointsTitle => 'Zatím žádné body trasy';

  @override
  String trackPointElevation(int elevation) {
    return 'Výška: $elevation m';
  }

  @override
  String get trackPointRemoveTooltip => 'Odebrat bod';

  @override
  String trackPointsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bodů trasy',
      many: '$count bodu trasy',
      few: '$count body trasy',
      one: '$count bod trasy',
    );
    return '$_temp0';
  }

  @override
  String get trackPointsTooltip => 'Body trasy';

  @override
  String get trackRemoveTooltip => 'Odebrat trasu';

  @override
  String get trackRenameTooltip => 'Přejmenovat trasu';

  @override
  String get trackRouteDetails => 'Detaily trasy';

  @override
  String trackSegmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segmentů',
      many: '$count segmentu',
      few: '$count segmenty',
      one: '$count segment',
    );
    return '$_temp0';
  }

  @override
  String get trackShowTooltip => 'Zobrazit trasu';

  @override
  String get trackTotalDistanceTooltip => 'Celková vzdálenost';

  @override
  String get trackUntitledRoute => 'Trasa bez názvu';

  @override
  String get welcomeDontShowAgain => 'Příště už nezobrazovat';

  @override
  String get welcomeFeatureEditTracks =>
      'Upravujte trasy a body přímo na mapě.';

  @override
  String get welcomeFeatureElevationProfile =>
      'Interaktivní výškový profil s detekcí stoupání a kategoriemi ve stylu cyklistických závodů.';

  @override
  String get welcomeFeatureGarminExport =>
      'Export GPX kompatibilní s course points pro Garmin.';

  @override
  String get welcomeFeatureTraceDeTrailImport =>
      'Import bodů z Trace de Trail jedním kliknutím (Nástroje → Import z Trace de Trail…).';

  @override
  String get welcomeGetStarted => 'Začít';

  @override
  String get welcomeImportHint =>
      'Začněte importem souboru GPX nebo vytvořením nové trasy';

  @override
  String get welcomeIntro =>
      'Odlehčený editor GPX tras pro trailové běžce a turisty. Plánujte, upravujte a anotujte trasy přímo v prohlížeči — bez nutnosti instalace.';

  @override
  String get welcomeNoRouteLoaded => 'Není načtena žádná trasa';

  @override
  String get welcomeSupportText =>
      'GPXR je zdarma a open source. Pokud vám pomohl, kávou podpoříte jeho další údržbu.';

  @override
  String get welcomeTitle => 'Vítejte v GPXR';

  @override
  String get wptAddByKmButton => 'Přidat podle km';

  @override
  String get wptAddByKmNoTrack =>
      'Nejprve načtěte trasu, abychom věděli, kde leží kilometrové značky';

  @override
  String get wptAddByKmTitle => 'Přidat bod podle km';

  @override
  String wptAddByKmTrackLength(String km) {
    return 'Délka trasy: $km km';
  }

  @override
  String wptAddedSummitWaypoints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Přidáno $count vrcholových bodů',
      many: 'Přidáno $count vrcholového bodu',
      few: 'Přidány $count vrcholové body',
      one: 'Přidán $count vrcholový bod',
    );
    return '$_temp0';
  }

  @override
  String wptAtDistance(String distance) {
    return 'na $distance';
  }

  @override
  String wptCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bodů',
      many: '$count bodu',
      few: '$count body',
      one: '$count bod',
    );
    return '$_temp0';
  }

  @override
  String get wptCutoffHelper => 'Závodní časový limit v tomto bodě';

  @override
  String get wptCutoffHint => '12:30 nebo 4:15:00';

  @override
  String get wptCutoffLabel => 'Časový limit (volitelné)';

  @override
  String wptDefaultName(String typeLabel, int number) {
    return '$typeLabel $number';
  }

  @override
  String get wptDefaultNameAidStation => 'Občerstvovací stanice';

  @override
  String get wptDefaultNameGeneric => 'Bod';

  @override
  String wptDistanceHelper(String length) {
    return 'Délka trasy: $length km — změnou hodnoty posunete bod po trase';
  }

  @override
  String get wptDistanceHint => 'např. 12,5';

  @override
  String get wptDistanceLabel => 'Vzdálenost (km)';

  @override
  String get wptEditTooltip => 'Upravit bod';

  @override
  String get wptEmptyHint =>
      'Přidejte zastávky jako občerstvovací stanice, vrcholy nebo zdroje vody';

  @override
  String get wptEmptyTitle => 'Zatím žádné body';

  @override
  String get wptNameHint => 'např. Občerstvovací stanice 1';

  @override
  String get wptNameOptionalLabel => 'Název (nepovinné)';

  @override
  String get wptNoNewClimbsFound => 'Žádná nová stoupání k označení';

  @override
  String wptOffTrackMeters(int meters) {
    return '$meters m mimo trasu';
  }

  @override
  String get wptRemoveTooltip => 'Odebrat bod';

  @override
  String get wptSnapTooltip => 'Přichytit k trase';

  @override
  String get wptTypeAidStation => 'Občerstvovací stanice';

  @override
  String get wptTypeCamp => 'Kemp';

  @override
  String get wptTypeDanger => 'Nebezpečí';

  @override
  String get wptTypeFinish => 'Cíl';

  @override
  String get wptTypeFood => 'Občerstvení';

  @override
  String get wptTypeGeneric => 'Obecný';

  @override
  String get wptTypeInfo => 'Info';

  @override
  String get wptTypeLabel => 'Typ';

  @override
  String get wptTypeMedical => 'Zdravotník';

  @override
  String get wptTypeParking => 'Parkoviště';

  @override
  String get wptTypeStart => 'Start';

  @override
  String get wptTypeSummit => 'Vrchol';

  @override
  String get wptTypeWater => 'Voda';

  @override
  String get wptUnnamed => 'Bez názvu';

  @override
  String get wptAddByPlaceButton => 'Hledat místo';

  @override
  String get wptAddByPlaceTitle => 'Přidat bod podle místa';

  @override
  String get wptAddByPlaceHelp =>
      'Vyhledejte místo nebo bod zájmu podle názvu. Výsledky jsou řazeny podle blízkosti k aktuálnímu výřezu mapy — posuňte mapu pro hledání jinde.';

  @override
  String get wptAddByPlaceNoKey => 'Hledání míst vyžaduje API klíč Mapy.com';

  @override
  String get wptPlaceQueryLabel => 'Název místa';

  @override
  String get wptPlaceQueryHint => 'např. Studánka, rozhledna, parkoviště';

  @override
  String get wptPlaceNoResults => 'Žádná místa nenalezena — zkuste jiný název';

  @override
  String wptPlaceSnapped(String km) {
    return 'Na trase na $km km — přichyceno k trati';
  }

  @override
  String wptPlaceOffTrack(String meters, String km) {
    return '$meters m od trasy (nejbližší bod na $km km). Bod si ponechá skutečnou polohu místa.';
  }

  @override
  String get drawerAddByPlace => 'Zadat podle místa…';

  @override
  String get mapAddByPlace => 'podle místa';
}
