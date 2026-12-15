import 'package:flutter/widgets.dart';
import 'package:portfolio_badrakova/l10n/app_localizations.dart';

extension BuildContextL10n on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
