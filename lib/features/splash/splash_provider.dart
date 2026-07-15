/// Splash screen provider for app initialization.
///
/// Loads the Gita JSON data, initializes Hive for bookmarks,
/// and loads user preferences (theme, font size) during startup.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/theme_provider.dart';
import '../../data/datasource/gita_local_datasource.dart';

/// Provider that performs all app initialization.
///
/// Returns `true` when initialization is complete.
final splashProvider = FutureProvider<bool>((ref) async {
  // Load Gita JSON data
  await GitaLocalDatasource.instance.loadData();

  // Initialize Hive for bookmarks
  await Hive.initFlutter();
  await Hive.openBox<String>(AppConstants.bookmarksBox);

  // Load saved theme preference
  await ref.read(themeModeProvider.notifier).loadTheme();

  // Load saved font size preference
  await ref.read(fontSizeProvider.notifier).loadFontSize();

  return true;
});
