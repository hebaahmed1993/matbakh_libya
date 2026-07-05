// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Libyan Kitchen';

  @override
  String get wheelHeader =>
      'Confused about what to cook today? 🤔\nSpin the wheel and let us decide!';

  @override
  String get spinButton => 'Spin the Wheel';

  @override
  String get favoritesTitle => 'Favorites';

  @override
  String get homeTitle => 'Home';

  @override
  String get winningTitle => 'Your meal today is! 🎉';

  @override
  String get cancel => 'Cancel';

  @override
  String get viewDetails => 'View Ingredients & Steps';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get changeLanguage => 'Change Language';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get lightMode => 'Light Mode';

  @override
  String get noRouteFound => 'No route found';

  @override
  String get loading => 'Loading...';

  @override
  String get errorOccurred => 'An error occurred, please try again';

  @override
  String get navHome => 'Home';

  @override
  String get navFavorites => 'Favorites';

  @override
  String get navDailyRecipe => 'Recipe of the Day';

  @override
  String get categoriesTitle => 'Kitchen Categories';

  @override
  String get errorCategories => 'Failed to load categories';

  @override
  String get errorFavorites => 'Failed to load favorites';

  @override
  String get emptyFavoritesTitle => 'No favorite recipes yet';

  @override
  String get emptyFavoritesSubtitle =>
      'Tap the heart icon on any recipe to save it here.';

  @override
  String get errorDailyRecipe => 'Failed to load recipes';

  @override
  String get appLogoSemantic => 'Libyan Kitchen Logo';

  @override
  String get removeFavorite => 'Remove from favorites';

  @override
  String get addFavorite => 'Add to favorites';

  @override
  String get minutes => 'minutes';

  @override
  String get persons => 'people';

  @override
  String get ingredients => 'Ingredients';

  @override
  String get instructions => 'Preparation Steps';

  @override
  String get errorLoadingRecipes => 'Failed to load recipes';

  @override
  String get noRecipesInCategory => 'No recipes found in this category yet';

  @override
  String get searchHint => 'Search for a recipe or ingredient...';

  @override
  String get noSearchResults => 'No recipes found, try another word!';

  @override
  String get searchResultsTitle => 'Search Results';
}
