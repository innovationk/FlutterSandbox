// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get helloWorld => 'Bonjour le monde!';

  @override
  String get please_fill_input => 'renseignez ce champ, s’il vous plaît';

  @override
  String get please_select_one => 'Choisissez un élément, s’il vous plaît';

  @override
  String get password => 'mot de passe';

  @override
  String get login => 'connexion';

  @override
  String get log_in => 'se connecter';

  @override
  String get email => 'email';

  @override
  String get forgotten_password => 'mot de passe oublié';

  @override
  String get settings => 'configuration';

  @override
  String get language => 'langue';
}
