import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/localization/l10n/app_localizations.dart';
import '../providers/category_providers.dart';
import '../widgets/recipe_category_card.dart';

import '../providers/search_provider.dart'; // 💡 استيراد بروفايدرات البحث
import '../widgets/recipe_card.dart'; // 💡 استيراد كارت الوصفة لعرض النتائج

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // مراقبة حالات البيانات والتصفية من الـ Providers
    final categoriesAsync = ref.watch(categoriesFutureProvider);
    final searchQuery = ref.watch(homeSearchQueryProvider);
    final filteredRecipesAsync = ref.watch(homeFilteredRecipesProvider);

    return categoriesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            l10n.errorCategories,
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
        ),
      ),
      data: (categories) {
        // تحديد ما إذا كان المستخدم يبحث بنشاط ولدينا نص مدخل
        final isSearching = searchQuery.isNotEmpty;

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // 1️⃣ حقل البحث المدمج داخل شاشة الـ HomePage كـ Widget
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: l10n.searchHint,
                    border: InputBorder.none,
                    icon: Icon(Icons.search, color: Theme.of(context).colorScheme.primary),
                    suffixIcon: isSearching
                        ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        ref.read(homeSearchQueryProvider.notifier).state = '';
                      },
                    )
                        : null,
                  ),
                  onChanged: (value) {
                    ref.read(homeSearchQueryProvider.notifier).state = value;
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 2️⃣ عرض المحتوى ديناميكياً بناءً على حالة البحث
            if (isSearching) ...[
              // عنوان خفيف لنتائج البحث
              _buildSectionTitle(l10n.searchResultsTitle ?? 'نتائج البحث'),
              const SizedBox(height: 10),

              // عرض نتائج البحث
              filteredRecipesAsync.when(
                loading: () => const Center(child: Padding(padding: EdgeInsets.all(24), child: CircularProgressIndicator())),
                error: (err, stack) => Center(child: Text(l10n.errorOccurred)),
                data: (recipes) {
                  if (recipes.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          children: [
                            Icon(Icons.search_off_outlined, size: 48, color: Theme.of(context).colorScheme.secondary.withOpacity(0.5)),
                            const SizedBox(height: 12),
                            Text(l10n.noSearchResults, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium),
                          ],
                        ),
                      ),
                    );
                  }

                  // عرض الوصفات المطابقة للبحث
                  return ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: recipes.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) => RecipeCard(recipe: recipes[index]),
                  );
                },
              ),
            ] else ...[
              // عرض عنوان التصنيفات الافتراضي والقائمة الأصلية
              _buildSectionTitle(l10n.categoriesTitle),
              const SizedBox(height: 10),

              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) => RecipeCategoryCard(category: categories[index]),
              ),
            ],
          ],
        );
      },
    );
  }

  // ويدجيت مساعدة لتنسيق العناوين بشكل موحد واحترافي
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
        fontWeight: FontWeight.w900,
      ),
    );
  }
}