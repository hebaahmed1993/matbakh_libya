import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'مطبخ ليبيا'**
  String get appTitle;

  /// No description provided for @wheelHeader.
  ///
  /// In ar, this message translates to:
  /// **'حايرة شن تطبخي اليوم؟ 🤔\nلفي العجلة وخلي القرار علينا!'**
  String get wheelHeader;

  /// No description provided for @spinButton.
  ///
  /// In ar, this message translates to:
  /// **'لف العجلة والعب'**
  String get spinButton;

  /// No description provided for @favoritesTitle.
  ///
  /// In ar, this message translates to:
  /// **'المفضلة'**
  String get favoritesTitle;

  /// No description provided for @homeTitle.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get homeTitle;

  /// No description provided for @winningTitle.
  ///
  /// In ar, this message translates to:
  /// **'وجبتك اليوم هي! 🎉'**
  String get winningTitle;

  /// No description provided for @cancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cancel;

  /// No description provided for @viewDetails.
  ///
  /// In ar, this message translates to:
  /// **'عرض المقادير والخطوات'**
  String get viewDetails;

  /// No description provided for @settingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get settingsTitle;

  /// No description provided for @changeLanguage.
  ///
  /// In ar, this message translates to:
  /// **'تغيير اللغة'**
  String get changeLanguage;

  /// No description provided for @darkMode.
  ///
  /// In ar, this message translates to:
  /// **'الوضع الداكن'**
  String get darkMode;

  /// No description provided for @lightMode.
  ///
  /// In ar, this message translates to:
  /// **'الوضع الفاتح'**
  String get lightMode;

  /// No description provided for @noRouteFound.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم العثور على المسار المطلوبة'**
  String get noRouteFound;

  /// No description provided for @loading.
  ///
  /// In ar, this message translates to:
  /// **'جاري التحميل...'**
  String get loading;

  /// No description provided for @errorOccurred.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ ما، يرجى المحاولة لاحقاً'**
  String get errorOccurred;

  /// No description provided for @navHome.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get navHome;

  /// No description provided for @navFavorites.
  ///
  /// In ar, this message translates to:
  /// **'المفضلة'**
  String get navFavorites;

  /// No description provided for @navDailyRecipe.
  ///
  /// In ar, this message translates to:
  /// **'وصفة اليوم'**
  String get navDailyRecipe;

  /// No description provided for @categoriesTitle.
  ///
  /// In ar, this message translates to:
  /// **'تصنيفات المطبخ'**
  String get categoriesTitle;

  /// No description provided for @errorCategories.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحميل التصنيفات'**
  String get errorCategories;

  /// No description provided for @errorFavorites.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحميل المفضلة'**
  String get errorFavorites;

  /// No description provided for @emptyFavoritesTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد وصفات مفضلة بعد'**
  String get emptyFavoritesTitle;

  /// No description provided for @emptyFavoritesSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اضغطي على علامة القلب في أي وصفة لحفظها هنا.'**
  String get emptyFavoritesSubtitle;

  /// No description provided for @errorDailyRecipe.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحميل الوصفات'**
  String get errorDailyRecipe;

  /// No description provided for @appLogoSemantic.
  ///
  /// In ar, this message translates to:
  /// **'شعار مطبخ ليبيا'**
  String get appLogoSemantic;

  /// No description provided for @removeFavorite.
  ///
  /// In ar, this message translates to:
  /// **'إزالة من المفضلة'**
  String get removeFavorite;

  /// No description provided for @addFavorite.
  ///
  /// In ar, this message translates to:
  /// **'إضافة للمفضلة'**
  String get addFavorite;

  /// No description provided for @minutes.
  ///
  /// In ar, this message translates to:
  /// **'دقيقة'**
  String get minutes;

  /// No description provided for @persons.
  ///
  /// In ar, this message translates to:
  /// **'أشخاص'**
  String get persons;

  /// No description provided for @ingredients.
  ///
  /// In ar, this message translates to:
  /// **'المكونات'**
  String get ingredients;

  /// No description provided for @instructions.
  ///
  /// In ar, this message translates to:
  /// **'طريقة التحضير'**
  String get instructions;

  /// No description provided for @errorLoadingRecipes.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحميل الوصفات'**
  String get errorLoadingRecipes;

  /// No description provided for @noRecipesInCategory.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد وصفات في هذا التصنيف حالياً'**
  String get noRecipesInCategory;

  /// No description provided for @searchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن وصفة أو مكون...'**
  String get searchHint;

  /// No description provided for @noSearchResults.
  ///
  /// In ar, this message translates to:
  /// **'لم نجد أي وصفة بهذا الاسم، جرب كلمة أخرى!'**
  String get noSearchResults;

  /// No description provided for @searchResultsTitle.
  ///
  /// In ar, this message translates to:
  /// **'نتائج البحث'**
  String get searchResultsTitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
