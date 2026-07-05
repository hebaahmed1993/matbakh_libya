

import 'package:flutter/material.dart';

import '../../../features/settings/presentation/pages/settings_page.dart';
import '../localization/l10n/app_localizations.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Drawer(
      child: Column(
        children: [
          // رأس القائمة الجانبية بتصميم متناسق مع لون التطبيق الأساسي
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.restaurant_menu,
                    size: 48,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.appTitle,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // خيار العودة للشاشة الرئيسية (العجلة)
          ListTile(
            leading: const Icon(Icons.casino_outlined),
            title: Text(l10n.spinButton),
            onTap: () {
              Navigator.pop(context); // إغلاق الـ Drawer
            },
          ),

          // خيار الانتقال لشاشة الإعدادات
          ListTile(
            leading: const Icon(Icons.settings_outlined),
            title: Text(l10n.settingsTitle),
            onTap: () {
              Navigator.pop(context); // إغلاق الـ Drawer أولاً
              // الانتقال المباشر لشاشة الإعدادات
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsPage()),
              );
            },
          ),

          const Spacer(),
          // رقم الإصدار بأسفل القائمة الجانبية كشكل جمالي واحترافي
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'v1.0.0',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}