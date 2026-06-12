import 'package:flutter/widgets.dart';
import 'package:web/web.dart' as web;

const _localeStorageKey = 'gpxr.locale.v1';

/// Global locale controller, mirroring the [AppTheme] pattern: a
/// [ValueNotifier] listened to by [GpxrApp] so flipping the language
/// rebuilds the [MaterialApp] with a new `locale`. Widgets pick up the
/// change through their `AppLocalizations.of(context)` dependency on
/// the Localizations scope — no extra subscription mechanism needed.
class AppLocale {
  static const supported = [Locale('en'), Locale('cs')];

  /// English is the default; Czech is opt-in via the drawer toggle.
  static final ValueNotifier<Locale> locale = ValueNotifier<Locale>(
    const Locale('en'),
  );

  /// Reads the persisted preference from localStorage and applies it.
  /// Call once from [main] before [runApp].
  static void init() {
    final v = web.window.localStorage.getItem(_localeStorageKey);
    final match = supported.where((l) => l.languageCode == v);
    if (match.isNotEmpty) {
      locale.value = match.first;
    }
  }

  static bool get isCzech => locale.value.languageCode == 'cs';

  /// Flips between English and Czech and persists the choice. Wired to
  /// the language tile at the bottom of the drawer.
  static void toggle() {
    locale.value = isCzech ? const Locale('en') : const Locale('cs');
    web.window.localStorage.setItem(
      _localeStorageKey,
      locale.value.languageCode,
    );
  }
}
