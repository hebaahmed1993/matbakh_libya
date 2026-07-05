import 'package:flutter/material.dart';

import '../../core/widgets/app_drawer.dart';
import '../core/localization/l10n/app_localizations.dart';
import '../features/daily_recipe/presentation/pages/daily_recipe_page.dart';
import '../features/favorites/presentation/pages/favorites_page.dart';
import '../features/recipes/presentation/pages/home_page.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  // 💡 الشاشات الآن عبارة عن ويدجيتس للمحتوى فقط ولا تحتوي على Scaffold أو AppBar داخلي
  static const _pages = [
    HomePage(),
    FavoritesPage(),
    DailyRecipePage(),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // 💡 دالة ذكية لتغيير عنوان الـ AppBar ديناميكياً بحسب الشاشة النشطة
    String _getAppBarTitle(int index) {
      switch (index) {
        case 0:
          return l10n.navHome;
        case 1:
          return l10n.navFavorites;
        case 2:
          return l10n.appTitle; // عنوان شاشة العجلة/التطبيق
        default:
          return l10n.appTitle;
      }
    }

    return Scaffold(
      // 1. الـ AppBar الموحد لكل الشاشات (سيتغير العنوان تلقائياً ويظهر زر الـ ☰ تلقائياً)
      appBar: AppBar(
        title: Text(_getAppBarTitle(_currentIndex)),
        centerTitle: true,
      ),

      // 2. الـ Drawer الموحد والجاهز للاستدعاء
      drawer: const AppDrawer(),

      // 3. المحتوى المتغير بدون تكرار الـ Scaffolds
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),

      // 4. شريط التنقل السفلي المترجم
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: l10n.navHome,
          ),
          NavigationDestination(
            icon: const Icon(Icons.favorite_border),
            selectedIcon: const Icon(Icons.favorite),
            label: l10n.navFavorites,
          ),
          NavigationDestination(
            icon: const Icon(Icons.today_outlined),
            selectedIcon: const Icon(Icons.today),
            label: l10n.navDailyRecipe,
          ),
        ],
      ),
    );
  }
}