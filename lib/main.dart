/// Entry point for the ଶ୍ରୀମଦ୍ ଭଗବଦ୍ ଗୀତା application.
///
/// Initializes the Riverpod provider scope and configures
/// the MaterialApp with GoRouter navigation, theme switching,
/// and font size responsiveness.
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait orientations for phones (tablets can rotate)
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  runApp(
    const ProviderScope(
      child: BhagavadGitaApp(),
    ),
  );
}

/// Root widget of the Bhagavad Gita application.
class BhagavadGitaApp extends ConsumerWidget {
  const BhagavadGitaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final fontSize = ref.watch(fontSizeProvider);

    return MaterialApp.router(
      title: 'ଶ୍ରୀମଦ୍ ଭଗବଦ୍ ଗୀତା',
      debugShowCheckedModeBanner: false,

      // Theme configuration
      theme: buildLightTheme(fontSize),
      darkTheme: buildDarkTheme(fontSize),
      themeMode: themeMode,

      // Router configuration
      routerConfig: appRouter,
    );
  }
}
