/// Search state management provider.
///
/// Performs instant in-memory search across all cached verse data.
/// Debounces user input to avoid excessive rebuilds.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasource/gita_local_datasource.dart';

/// The current search query string.
final searchQueryProvider = StateProvider<String>((ref) => '');

/// Provides search results based on the current query.
///
/// Filters through all cached verses instantly since data is in memory.
final searchResultsProvider = Provider<List<SearchResult>>((ref) {
  final query = ref.watch(searchQueryProvider);
  if (query.trim().isEmpty) return [];
  return GitaLocalDatasource.instance.search(query);
});
