/// Verse state management provider.
///
/// Handles saving and loading the last read position
/// for the "Continue Reading" feature.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';

/// Saves the current reading position (chapter + verse) to SharedPreferences.
final saveReadingPositionProvider =
    Provider.family<void Function(), ({int chapter, int verse})>((ref, pos) {
  return () async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(AppConstants.keyLastChapter, pos.chapter);
    await prefs.setInt(AppConstants.keyLastVerse, pos.verse);
  };
});
