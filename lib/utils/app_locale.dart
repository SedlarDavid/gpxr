import 'package:flutter/widgets.dart';

import '../l10n/generated/app_localizations.dart';
import 'local_store.dart';

const _localeStorageKey = 'gpxr.locale.v1';

/// Global locale controller, mirroring the [AppTheme] pattern: a
/// [ValueNotifier] listened to by [GpxrApp] so flipping the language
/// rebuilds the [MaterialApp] with a new `locale`. Widgets pick up the
/// change through their `AppLocalizations.of(context)` dependency on
/// the Localizations scope — no extra subscription mechanism needed.
class AppLocale {
  /// Persistence seam; tests swap in an [InMemoryLocalStore].
  static LocalStore store = createLocalStore();

  /// English is the default; Czech is opt-in via the drawer toggle.
  static final ValueNotifier<Locale> locale = ValueNotifier<Locale>(
    const Locale('en'),
  );

  /// Reads the persisted preference and applies it when it matches one
  /// of the generated [AppLocalizations.supportedLocales] — the single
  /// source of truth for what languages exist. Call once from [main]
  /// before [runApp].
  static void init() {
    final v = store.get(_localeStorageKey);
    for (final l in AppLocalizations.supportedLocales) {
      if (l.languageCode == v) {
        locale.value = l;
        return;
      }
    }
  }

  static bool get isCzech => locale.value.languageCode == 'cs';

  /// Flips between English and Czech and persists the choice. Wired to
  /// the language tile at the bottom of the drawer.
  static void toggle() {
    locale.value = isCzech ? const Locale('en') : const Locale('cs');
    store.set(_localeStorageKey, locale.value.languageCode);
  }
}
