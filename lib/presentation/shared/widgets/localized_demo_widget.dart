import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';

class LocalizedDemoWidget extends StatelessWidget {
  const LocalizedDemoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () {
              // Show language selector
              showModalBottomSheet(
                context: context,
                builder: (context) => const LanguageBottomSheet(),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.welcome,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.welcomeBack,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            // Demo buttons with localized text
            ElevatedButton(onPressed: () {}, child: Text(l10n.loginButton)),
            const SizedBox(height: 12),
            OutlinedButton(onPressed: () {}, child: Text(l10n.registerButton)),
            const SizedBox(height: 12),
            TextButton(onPressed: () {}, child: Text(l10n.forgotPassword)),
            const SizedBox(height: 24),
            // Demo form fields
            TextFormField(
              decoration: InputDecoration(
                labelText: l10n.email,
                hintText: l10n.enterValidEmail,
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              decoration: InputDecoration(
                labelText: l10n.password,
                hintText: l10n.passwordTooShort,
              ),
              obscureText: true,
            ),
            const SizedBox(height: 24),
            // Demo messages
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(l10n.loginSuccess),
            ),
          ],
        ),
      ),
    );
  }
}

class LanguageBottomSheet extends StatelessWidget {
  const LanguageBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentLocale = Localizations.localeOf(context);

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.language, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          ListTile(
            title: const Text('English'),
            trailing: currentLocale.languageCode == 'en'
                ? const Icon(Icons.check)
                : null,
            onTap: () => Navigator.of(context).pop(),
          ),
          ListTile(
            title: const Text('සිංහල'),
            trailing: currentLocale.languageCode == 'si'
                ? const Icon(Icons.check)
                : null,
            onTap: () => Navigator.of(context).pop(),
          ),
          ListTile(
            title: const Text('தமிழ்'),
            trailing: currentLocale.languageCode == 'ta'
                ? const Icon(Icons.check)
                : null,
            onTap: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}
