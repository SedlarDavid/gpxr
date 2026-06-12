import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'l10n/l10n.dart';
import 'providers/gpx_provider.dart';
import 'screens/editor_screen.dart';
import 'utils/app_locale.dart';
import 'utils/theme.dart';

void main() {
  AppTheme.init();
  AppLocale.init();
  runApp(const GpxrApp());
}

class GpxrApp extends StatelessWidget {
  const GpxrApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GpxProvider(),
      // ValueListenableBuilder rebuilds the entire MaterialApp when the
      // user flips the brightness toggle in the toolbar — that cascade
      // lets the static AppTheme color getters return the new palette
      // to every widget without us having to thread context through
      // ~170 call sites.
      child: ValueListenableBuilder<ThemeMode>(
        valueListenable: AppTheme.themeMode,
        // The locale notifier nests inside the theme one for the same
        // reason: a language flip swaps MaterialApp.locale, and every
        // widget reading AppLocalizations.of(context) depends on the
        // Localizations scope, so it rebuilds with the new strings.
        builder: (_, mode, _) => ValueListenableBuilder<Locale>(
          valueListenable: AppLocale.locale,
          builder: (_, locale, _) => MaterialApp(
            title: 'GPXR - GPX Route Editor',
            onGenerateTitle: (context) => context.l10n.appTitle,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme(),
            darkTheme: AppTheme.darkTheme(),
            themeMode: mode,
            locale: locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: AppThemeScope(child: const EditorScreen()),
          ),
        ),
      ),
    );
  }
}
