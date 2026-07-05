import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';

import '../../../../app/app_routes.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../recipes/presentation/providers/recipe_providers.dart';
import '../providers/daily_recipe_providers.dart';

class DailyRecipePage extends ConsumerStatefulWidget {
  const DailyRecipePage({super.key});

  @override
  ConsumerState<DailyRecipePage> createState() => _DailyRecipePageState();
}

class _DailyRecipePageState extends ConsumerState<DailyRecipePage> {
  final StreamController<int> _selectedController = StreamController<int>.broadcast();
  bool _isSpinning = false;

  @override
  void dispose() {
    _selectedController.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final recipesAsync = ref.watch(recipesProvider);
    final l10n = AppLocalizations.of(context)!;

    return recipesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text(l10n.errorDailyRecipe)),
      data: (allRecipes) {
        final wheelRecipes = allRecipes.take(6).toList();

        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                l10n.wheelHeader,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              AspectRatio(
                aspectRatio: 1,
                child: FortuneWheel(
                  selected: _selectedController.stream,
                  animateFirst: false,
                  items: [
                    for (int i = 0; i < wheelRecipes.length; i++)
                      FortuneItem(
                        child: Text(
                          wheelRecipes[i].title,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                        style: FortuneItemStyle(
                          color: i % 2 == 0
                              ? Theme.of(context).colorScheme.primaryContainer
                              : Theme.of(context).colorScheme.surfaceVariant,
                          borderColor: Theme.of(context).colorScheme.primary,
                          borderWidth: 2,
                        ),
                      ),
                  ],
                  onAnimationEnd: () {
                    setState(() => _isSpinning = false);

                    final selectedIndex = ref.read(dailyWheelSelectionProvider);
                    final winningRecipe = wheelRecipes[selectedIndex];

                    _showWinningDialog(context, winningRecipe);
                  },
                ),
              ),

              const SizedBox(height: 40),

              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                ),
                onPressed: _isSpinning
                    ? null
                    : () {
                  setState(() => _isSpinning = true);

                  final nextIndex = ref.read(getWheelWinnerProvider).call(wheelRecipes);

                  ref.read(dailyWheelSelectionProvider.notifier).updateIndex(nextIndex);
                  _selectedController.add(nextIndex);
                },
                icon: const Icon(Icons.casino_outlined),
                label: Text(l10n.spinButton, style: const TextStyle(fontSize: 18)),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showWinningDialog(BuildContext context, dynamic winningRecipe) {
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.winningTitle, textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              winningRecipe.title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w900,
                color: Theme.of(context).colorScheme.primary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(winningRecipe.description, textAlign: TextAlign.center),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.of(context).pushNamed(
                AppRoutes.recipeDetails,
                arguments: winningRecipe,
              );
            },
            child: Text(l10n.viewDetails),
          ),
        ],
      ),
    );
  }
}