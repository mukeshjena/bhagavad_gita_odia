/// Application routing configuration using GoRouter.
///
/// Defines all named routes and handles path parameters
/// for chapter and verse navigation.
library;

import 'package:go_router/go_router.dart';

import '../../features/bookmarks/bookmarks_screen.dart';
import '../../features/chapter/chapter_screen.dart';
import '../../features/chapters/chapters_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/search/search_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/verse/verse_screen.dart';

/// Route name constants for type-safe navigation.
class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String home = '/home';
  static const String chapters = '/chapters';
  static const String chapter = '/chapter/:chapterId';
  static const String verse = '/verse/:chapterId/:verseId';
  static const String search = '/search';
  static const String bookmarks = '/bookmarks';
  static const String settings = '/settings';

  /// Builds the chapter route path with the given [chapterId].
  static String chapterPath(int chapterId) => '/chapter/$chapterId';

  /// Builds the verse route path with the given [chapterId] and [verseId].
  static String versePath(int chapterId, int verseId) =>
      '/verse/$chapterId/$verseId';
}

/// Creates and configures the application's [GoRouter].
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: AppRoutes.chapters,
      builder: (context, state) => const ChaptersScreen(),
    ),
    GoRoute(
      path: '/chapter/:chapterId',
      builder: (context, state) {
        final chapterId =
            int.tryParse(state.pathParameters['chapterId'] ?? '') ?? 1;
        return ChapterScreen(chapterId: chapterId);
      },
    ),
    GoRoute(
      path: '/verse/:chapterId/:verseId',
      builder: (context, state) {
        final chapterId =
            int.tryParse(state.pathParameters['chapterId'] ?? '') ?? 1;
        final verseId =
            int.tryParse(state.pathParameters['verseId'] ?? '') ?? 1;
        return VerseScreen(chapterId: chapterId, verseId: verseId);
      },
    ),
    GoRoute(
      path: AppRoutes.search,
      builder: (context, state) => const SearchScreen(),
    ),
    GoRoute(
      path: AppRoutes.bookmarks,
      builder: (context, state) => const BookmarksScreen(),
    ),
    GoRoute(
      path: AppRoutes.settings,
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);
