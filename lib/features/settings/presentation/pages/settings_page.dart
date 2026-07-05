import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../../core/localization/locale_provider.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final themeMode = ref.watch(themeModeProvider);
    final currentLocale = ref.watch(localeProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settingsTitle),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // 🌓 كرت التحكم في الوضع الداكن (Dark Mode)
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: SwitchListTile(
              title: Text(l10n.darkMode, style: const TextStyle(fontWeight: FontWeight.bold)),
              secondary: Icon(
                themeMode == ThemeMode.dark ? Icons.dark_mode : Icons.light_mode,
                color: Theme.of(context).colorScheme.primary,
              ),
              value: themeMode == ThemeMode.dark,
              onChanged: (bool value) {
                ref.read(themeModeProvider.notifier).toggleTheme();
              },
            ),
          ),
          const SizedBox(height: 12),

          // 🌐 كرت التحكم في لغة التطبيق
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: Icon(Icons.language, color: Theme.of(context).colorScheme.primary),
              title: Text(l10n.changeLanguage, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(currentLocale.languageCode == 'ar' ? 'العربية' : 'English'),
              trailing: Icon(
                Directionality.of(context) == TextDirection.rtl
                    ? Icons.keyboard_arrow_left
                    : Icons.keyboard_arrow_right,
              ),
              onTap: () {
                ref.read(localeProvider.notifier).toggleLocale();
              },
            ),
          ),
        ],
      ),
    );
  }
}