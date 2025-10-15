import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/localization/localization_helper.dart';

class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final currentLocale = Localizations.localeOf(context);

    return PopupMenuButton<Locale>(
      onSelected: (Locale locale) {
        // This would typically be handled by a locale bloc/cubit
        // For now, we'll just show how to access localized strings
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(
                context,
              )!.languageChanged(_getLanguageName(locale.languageCode)),
            ),
          ),
        );
      },
      itemBuilder: (BuildContext context) => LocalizationHelper.supportedLocales
          .map(
            (locale) => PopupMenuItem<Locale>(
              value: locale,
              child: Row(
                children: [
                  Text(_getLanguageName(locale.languageCode)),
                  const SizedBox(width: 8),
                  if (currentLocale.languageCode == locale.languageCode)
                    const Icon(Icons.check, size: 16),
                ],
              ),
            ),
          )
          .toList(),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_getLanguageName(currentLocale.languageCode)),
            const Icon(Icons.arrow_drop_down),
          ],
        ),
      ),
    );
  }

  String _getLanguageName(String languageCode) {
    switch (languageCode) {
      case 'en':
        return 'English';
      case 'si':
        return 'සිංහල';
      case 'ta':
        return 'தமிழ்';
      default:
        return languageCode;
    }
  }
}

// Extension to add a languageChanged method to AppLocalizations
extension AppLocalizationsExtension on AppLocalizations {
  String languageChanged(String languageName) {
    return '$languageChangedTo $languageName';
  }

  String get languageChangedTo => 'Language changed to';
}
