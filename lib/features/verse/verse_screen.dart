/// Verse detail screen — the core reading experience.
///
/// Displays the full verse content: Sanskrit in Odia script,
/// Odia meaning, and detailed explanation. Supports swipe navigation
/// between verses using [PageView], and provides bookmark, copy,
/// and share actions in a bottom bar.
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';
import '../../core/router/app_router.dart';
import '../../core/utils/string_utils.dart';
import '../../data/datasource/gita_local_datasource.dart';
import '../../data/models/chapter_model.dart';
import '../../data/models/verse_model.dart';
import '../bookmarks/bookmarks_provider.dart';

class VerseScreen extends ConsumerStatefulWidget {
  /// The chapter number (1-18).
  final int chapterId;

  /// The initial verse number to display.
  final int verseId;

  const VerseScreen({
    super.key,
    required this.chapterId,
    required this.verseId,
  });

  @override
  ConsumerState<VerseScreen> createState() => _VerseScreenState();
}

class _VerseScreenState extends ConsumerState<VerseScreen> {
  late PageController _pageController;
  late ChapterModel _chapter;
  late int _currentVerseIndex;

  @override
  void initState() {
    super.initState();
    _chapter = GitaLocalDatasource.instance.getChapter(widget.chapterId)!;
    _currentVerseIndex = _chapter.verses
        .indexWhere((v) => v.verse == widget.verseId)
        .clamp(0, _chapter.verses.length - 1);
    _pageController = PageController(initialPage: _currentVerseIndex);
    _savePosition(_chapter.verses[_currentVerseIndex].verse);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  /// Saves current reading position to SharedPreferences.
  Future<void> _savePosition(int verseNumber) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(AppConstants.keyLastChapter, widget.chapterId);
    await prefs.setInt(AppConstants.keyLastVerse, verseNumber);
  }

  /// Generates shareable text for a verse.
  String _getShareText(VerseModel verse) {
    return '${AppConstants.appName}\n\n'
        'ଅଧ୍ୟାୟ ${StringUtils.toOdiaNumeral(_chapter.chapter)} · '
        'ଶ୍ଲୋକ ${StringUtils.toOdiaNumeral(verse.verse)}\n\n'
        '${verse.sanskritOdia}\n\n'
        'ଅର୍ଥ:\n${verse.meaning}';
  }

  void _goToPrevious() {
    if (_currentVerseIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else if (_chapter.chapter > 1) {
      // Navigate to last verse of previous chapter
      final prevChapter =
          GitaLocalDatasource.instance.getChapter(_chapter.chapter - 1);
      if (prevChapter != null && prevChapter.verses.isNotEmpty) {
        context.pushReplacement(
          AppRoutes.versePath(
            prevChapter.chapter,
            prevChapter.verses.last.verse,
          ),
        );
      }
    }
  }

  void _goToNext() {
    if (_currentVerseIndex < _chapter.verses.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // Navigate to first verse of next chapter
      final nextChapter =
          GitaLocalDatasource.instance.getChapter(_chapter.chapter + 1);
      if (nextChapter != null && nextChapter.verses.isNotEmpty) {
        context.pushReplacement(
          AppRoutes.versePath(
            nextChapter.chapter,
            nextChapter.verses.first.verse,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'ଅଧ୍ୟାୟ ${StringUtils.toOdiaNumeral(_chapter.chapter)}',
        ),
        actions: [
          // Chapter name subtitle
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                _chapter.chapterName,
                style: theme.textTheme.bodySmall,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Verse content (swipeable)
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: _chapter.verses.length,
              onPageChanged: (index) {
                setState(() {
                  _currentVerseIndex = index;
                });
                _savePosition(_chapter.verses[index].verse);
              },
              itemBuilder: (context, index) {
                return _buildVerseContent(
                  context,
                  theme,
                  _chapter.verses[index],
                );
              },
            ),
          ),

          // Bottom action bar
          _buildBottomBar(theme),
        ],
      ),
    );
  }

  Widget _buildVerseContent(
    BuildContext context,
    ThemeData theme,
    VerseModel verse,
  ) {
    final size = MediaQuery.sizeOf(context);
    final isTablet = size.shortestSide >= 600;
    final horizontalPadding =
        isTablet ? size.width * 0.12 : AppConstants.screenPadding;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        horizontalPadding,
        16,
        horizontalPadding,
        24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Verse number header
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'ଶ୍ଲୋକ ${StringUtils.toOdiaNumeral(verse.verse)}',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 28),

          // Sanskrit text in Odia script
          Text(
            verse.sanskritOdia,
            style: theme.textTheme.headlineSmall?.copyWith(
              height: 1.8,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 24),

          Divider(color: theme.dividerTheme.color),
          const SizedBox(height: 24),

          // ── ଅର୍ଥ (Meaning) ──────────────────────────────
          Text(
            'ଅର୍ଥ',
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            verse.meaning,
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 24),

          Divider(color: theme.dividerTheme.color),
          const SizedBox(height: 24),

          // ── ବ୍ୟାଖ୍ୟା (Explanation) ──────────────────────
          Text(
            'ବ୍ୟାଖ୍ୟା',
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            verse.explanation,
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildBottomBar(ThemeData theme) {
    final verse = _chapter.verses[_currentVerseIndex];
    final bookmarkKey = '${_chapter.chapter}:${verse.verse}';
    final isBookmarked = ref.watch(bookmarksProvider).contains(bookmarkKey);

    final canGoPrev =
        _currentVerseIndex > 0 || _chapter.chapter > 1;
    final canGoNext =
        _currentVerseIndex < _chapter.verses.length - 1 ||
        _chapter.chapter < 18;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.08),
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Previous
            IconButton(
              onPressed: canGoPrev ? _goToPrevious : null,
              icon: const Icon(Icons.chevron_left_rounded),
              tooltip: 'ପୂର୍ବ',
              iconSize: 28,
            ),

            // Bookmark
            IconButton(
              onPressed: () {
                ref
                    .read(bookmarksProvider.notifier)
                    .toggleBookmark(bookmarkKey);
              },
              icon: Icon(
                isBookmarked
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_outline_rounded,
                color:
                    isBookmarked ? theme.colorScheme.primary : null,
              ),
              tooltip: isBookmarked ? 'ବୁକ୍‌ମାର୍କ ହଟାନ୍ତୁ' : 'ବୁକ୍‌ମାର୍କ କରନ୍ତୁ',
              iconSize: 26,
            ),

            // Copy
            IconButton(
              onPressed: () {
                Clipboard.setData(
                  ClipboardData(text: _getShareText(verse)),
                );
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('କପି ହେଲା'),
                      duration: Duration(seconds: 1),
                    ),
                  );
                }
              },
              icon: const Icon(Icons.copy_rounded),
              tooltip: 'କପି',
              iconSize: 24,
            ),

            // Share
            IconButton(
              onPressed: () {
                SharePlus.instance.share(
                  ShareParams(text: _getShareText(verse)),
                );
              },
              icon: const Icon(Icons.share_rounded),
              tooltip: 'ସେୟାର୍',
              iconSize: 24,
            ),

            // Next
            IconButton(
              onPressed: canGoNext ? _goToNext : null,
              icon: const Icon(Icons.chevron_right_rounded),
              tooltip: 'ପର',
              iconSize: 28,
            ),
          ],
        ),
      ),
    );
  }
}
