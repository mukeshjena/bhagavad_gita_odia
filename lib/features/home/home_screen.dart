/// Home screen — the main landing page of the app.
///
/// Displays the app branding, a "Continue Reading" card (if the user
/// has previously read a verse), and navigation to browse chapters.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';
import '../../core/router/app_router.dart';
import '../../core/utils/string_utils.dart';
import '../../data/datasource/gita_local_datasource.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int? _lastChapter;
  int? _lastVerse;

  @override
  void initState() {
    super.initState();
    _loadLastRead();
  }

  Future<void> _loadLastRead() async {
    final prefs = await SharedPreferences.getInstance();
    final chapter = prefs.getInt(AppConstants.keyLastChapter);
    final verse = prefs.getInt(AppConstants.keyLastVerse);

    if (mounted && chapter != null && verse != null) {
      setState(() {
        _lastChapter = chapter;
        _lastVerse = verse;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final isTablet = size.shortestSide >= 600;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: isTablet ? size.width * 0.15 : AppConstants.screenPadding,
            vertical: 32,
          ),
          child: Column(
            children: [
              const SizedBox(height: 32),

              // App Logo
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  AppConstants.appLogoPath,
                  width: isTablet ? 140 : 100,
                  height: isTablet ? 140 : 100,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: isTablet ? 140 : 100,
                    height: isTablet ? 140 : 100,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.menu_book_rounded,
                      size: isTablet ? 70 : 50,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // App Name
              Text(
                AppConstants.appName,
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                AppConstants.appSubtitle,
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              // Continue Reading Card
              if (_lastChapter != null && _lastVerse != null)
                _buildContinueReadingCard(theme),

              if (_lastChapter != null && _lastVerse != null)
                const SizedBox(height: 16),

              // Browse Chapters Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => context.push(AppRoutes.chapters),
                  icon: const Icon(Icons.list_rounded),
                  label: const Text('ଅଧ୍ୟାୟ ସମୂହ ଦେଖନ୍ତୁ'),
                ),
              ),
              const SizedBox(height: 40),

              // Bottom navigation icons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildNavIcon(
                    context,
                    theme,
                    Icons.search_rounded,
                    'ଖୋଜନ୍ତୁ',
                    () => context.push(AppRoutes.search),
                  ),
                  _buildNavIcon(
                    context,
                    theme,
                    Icons.bookmark_outline_rounded,
                    'ବୁକ୍‌ମାର୍କ',
                    () => context.push(AppRoutes.bookmarks),
                  ),
                  _buildNavIcon(
                    context,
                    theme,
                    Icons.settings_outlined,
                    'ସେଟିଂସ୍',
                    () => context.push(AppRoutes.settings),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContinueReadingCard(ThemeData theme) {
    // Get chapter name for display
    final chapter = GitaLocalDatasource.instance.getChapter(_lastChapter!);
    final chapterName = chapter?.chapterName ?? '';

    return SizedBox(
      width: double.infinity,
      child: Card(
        child: InkWell(
          onTap: () {
            context.push(AppRoutes.versePath(_lastChapter!, _lastVerse!));
          },
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.cardPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.auto_stories_rounded,
                      color: theme.colorScheme.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'ପଢ଼ିବା ଜାରି ରଖନ୍ତୁ',
                      style: theme.textTheme.labelLarge,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'ଅଧ୍ୟାୟ ${StringUtils.toOdiaNumeral(_lastChapter!)} · ଶ୍ଲୋକ ${StringUtils.toOdiaNumeral(_lastVerse!)}',
                  style: theme.textTheme.titleMedium,
                ),
                if (chapterName.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    chapterName,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavIcon(
    BuildContext context,
    ThemeData theme,
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              size: 28,
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
