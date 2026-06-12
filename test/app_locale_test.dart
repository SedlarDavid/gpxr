import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gpxr/utils/app_locale.dart';
import 'package:gpxr/utils/local_store_stub.dart';

void main() {
  // Mirrors the private key in app_locale.dart; a rename there must be
  // paired with a migration, so the duplication is the point.
  const storageKey = 'gpxr.locale.v1';

  late InMemoryLocalStore store;

  setUp(() {
    store = InMemoryLocalStore();
    AppLocale.store = store;
    AppLocale.locale.value = const Locale('en');
  });

  group('init', () {
    test('applies persisted cs', () {
      store.values[storageKey] = 'cs';
      AppLocale.init();
      expect(AppLocale.locale.value, const Locale('cs'));
    });

    test('keeps English default when nothing is persisted', () {
      AppLocale.init();
      expect(AppLocale.locale.value, const Locale('en'));
    });

    test('ignores an unsupported persisted code', () {
      store.values[storageKey] = 'fr';
      AppLocale.init();
      expect(AppLocale.locale.value, const Locale('en'));
    });
  });

  group('toggle', () {
    test('flips English to Czech and persists it', () {
      AppLocale.toggle();
      expect(AppLocale.locale.value, const Locale('cs'));
      expect(store.values[storageKey], 'cs');
    });

    test('flips Czech back to English and persists it', () {
      AppLocale.locale.value = const Locale('cs');
      AppLocale.toggle();
      expect(AppLocale.locale.value, const Locale('en'));
      expect(store.values[storageKey], 'en');
    });
  });
}
