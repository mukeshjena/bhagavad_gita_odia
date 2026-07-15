/// Application-wide constants for the Bhagavad Gita Odia app.
///
/// Contains keys for SharedPreferences, Hive box names,
/// and other application-level constants.
library;

class AppConstants {
  AppConstants._();

  // ── App Info ──────────────────────────────────────────────
  static const String appName = 'ଶ୍ରୀମଦ୍ ଭଗବଦ୍ ଗୀତା';
  static const String appSubtitle = 'ସମ୍ପୂର୍ଣ୍ଣ ଓଡ଼ିଆ ଅନୁବାଦ';

  // ── Asset Paths ───────────────────────────────────────────
  static const String gitaJsonPath = 'assets/data/gita.json';
  static const String appLogoPath = 'assets/images/app_logo.png';

  // ── SharedPreferences Keys ────────────────────────────────
  static const String keyThemeMode = 'theme_mode';
  static const String keyFontSize = 'font_size';
  static const String keyLastChapter = 'last_chapter';
  static const String keyLastVerse = 'last_verse';

  // ── Hive ──────────────────────────────────────────────────
  static const String bookmarksBox = 'bookmarks';

  // ── Font Size Defaults ────────────────────────────────────
  static const double fontSizeSmall = 14.0;
  static const double fontSizeMedium = 18.0;
  static const double fontSizeLarge = 22.0;
  static const double fontSizeExtraLarge = 26.0;
  static const double defaultFontSize = 18.0;

  // ── UI Constants ──────────────────────────────────────────
  static const double borderRadius = 12.0;
  static const double cardPadding = 16.0;
  static const double screenPadding = 20.0;
}
