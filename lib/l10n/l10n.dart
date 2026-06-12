import 'package:flutter/widgets.dart';
import 'generated/app_localizations.dart';

export 'generated/app_localizations.dart';

/// Shorthand so call sites read `context.l10n.exportGpx` instead of
/// `AppLocalizations.of(context).exportGpx`.
extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
