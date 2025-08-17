import 'package:flutter/material.dart';

class LanguageSwitcher extends StatelessWidget {
  final Function(Locale) onLocaleChange;

  const LanguageSwitcher({super.key, required this.onLocaleChange});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          onPressed: () => onLocaleChange(const Locale('en')),
          child: const Text('English'),
        ),
        const SizedBox(width: 20),
        ElevatedButton(
          onPressed: () => onLocaleChange(const Locale('fr')),
          child: const Text('Français'),
        ),
      ],
    );
  }
}
