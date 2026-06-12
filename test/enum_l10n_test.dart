import 'package:flutter_test/flutter_test.dart';
import 'package:gpxr/l10n/enum_l10n.dart';
import 'package:gpxr/l10n/generated/app_localizations.dart';
import 'package:gpxr/l10n/generated/app_localizations_cs.dart';
import 'package:gpxr/l10n/generated/app_localizations_en.dart';
import 'package:gpxr/models/gpx_models.dart';
import 'package:gpxr/utils/climb_detector.dart';
import 'package:gpxr/utils/descent_detector.dart';

void main() {
  final locales = <String, AppLocalizations>{
    'en': AppLocalizationsEn(),
    'cs': AppLocalizationsCs(),
  };

  for (final entry in locales.entries) {
    final l10n = entry.value;

    group('localizedLabel (${entry.key})', () {
      test('every WaypointType maps to a distinct non-empty string', () {
        final labels = WaypointType.values
            .map((t) => t.localizedLabel(l10n))
            .toList();
        expect(labels, everyElement(isNotEmpty));
        expect(labels.toSet(), hasLength(WaypointType.values.length));
      });

      test('every ActivityType maps to a distinct non-empty string', () {
        final labels = ActivityType.values
            .map((t) => t.localizedLabel(l10n))
            .toList();
        expect(labels, everyElement(isNotEmpty));
        expect(labels.toSet(), hasLength(ActivityType.values.length));
      });

      test('every ClimbCategory maps to a distinct non-empty string', () {
        final labels = ClimbCategory.values
            .map((c) => c.localizedLabel(l10n))
            .toList();
        expect(labels, everyElement(isNotEmpty));
        expect(labels.toSet(), hasLength(ClimbCategory.values.length));
      });

      test('DescentCategory intentionally shares the climb keys', () {
        // Climb and descent categories render the same badge wording;
        // this pins the deliberate key-sharing documented in
        // enum_l10n.dart so an accidental split shows up here.
        for (final descent in DescentCategory.values) {
          final climb = ClimbCategory.values.byName(descent.name);
          expect(
            descent.localizedLabel(l10n),
            climb.localizedLabel(l10n),
            reason: '${descent.name} should reuse the climb label',
          );
        }
      });
    });
  }

  test('English localized labels match the data-layer enum labels', () {
    final l10n = AppLocalizationsEn();
    for (final type in WaypointType.values) {
      expect(
        type.localizedLabel(l10n),
        type.label,
        reason:
            'EN display label for ${type.name} should equal the GPX data '
            'label so the English UI and exported data stay aligned',
      );
    }
  });
}
