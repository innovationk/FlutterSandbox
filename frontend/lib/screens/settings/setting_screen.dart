import 'package:flutter/material.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/screens/settings/language_switcher.dart';

class SettingScreen extends StatelessWidget {
  final Function(Locale) onLocaleChange;
  const SettingScreen({super.key, required this.onLocaleChange});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [Text(localizations?.settings ?? 'Settings')],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [LanguageSwitcher(onLocaleChange: onLocaleChange)],
        ),
      ],
    );
  }
}
