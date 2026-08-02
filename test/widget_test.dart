// Smoke test — boots the GPXR app and confirms the empty-state copy
// renders. Replaces the auto-generated counter-app stub from
// `flutter create` (the App was renamed to GpxrApp long ago).

// The app tree imports package:web (localStorage, file pickers), which
// only compiles for the browser — run with `--platform chrome`.
@Tags(['browser', 'skip_very_good_optimization'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:gpxr/l10n/generated/app_localizations_en.dart';
import 'package:gpxr/main.dart';

void main() {
  testWidgets('App boots into empty state', (WidgetTester tester) async {
    await tester.pumpWidget(const GpxrApp());
    // Look the copy up through the generated localizations rather than
    // duplicating the ARB value as a literal, so an EN copy tweak can't
    // break the smoke test for the wrong reason.
    expect(
      find.text(AppLocalizationsEn().welcomeNoRouteLoaded),
      findsOneWidget,
    );
  });
}
