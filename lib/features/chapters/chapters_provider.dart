/// Provider for accessing the list of Gita chapters.
///
/// Simply exposes the cached chapter data from the local datasource.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasource/gita_local_datasource.dart';
import '../../data/models/chapter_model.dart';

/// Provides the list of all 18 chapters.
final chaptersProvider = Provider<List<ChapterModel>>((ref) {
  return GitaLocalDatasource.instance.chapters;
});
